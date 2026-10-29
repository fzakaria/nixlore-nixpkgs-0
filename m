From: "wdoeland" <wdoeland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/linux-kernel: resuming from suspend triggers shutdown/poweroff
Date: Thu, 29 Oct 2026 13:26:59 +0000
Message-ID: <577729.c6497958646@nixpkgs.nixlore.dev>
In-Reply-To: <577729@nixpkgs.nixlore.dev>
References: <577729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577729#issuecomment-6497958646
X-GitHub-Login: wdoeland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue on my Thinkpad P14s gen3 with AMD Ryzen but running Nixos 26.05

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.57, NixOS, 26.05 (Yarara), 26.05.12658.1f607aa79b63`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/4fn5q60vi29f6rxmq27rln0y4zdjcc2a-nixos-26.05/nixos`

Blacklisting the tiny_power_button module seems to have fixed it for me.
