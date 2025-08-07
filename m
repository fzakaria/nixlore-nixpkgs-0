From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mindustry or mindustry-wayland: no sound
Date: Thu, 07 Aug 2025 13:55:08 +0000
Message-ID: <431572.c3164310525@nixpkgs.nixlore.dev>
In-Reply-To: <431572@nixpkgs.nixlore.dev>
References: <431572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431572#issuecomment-3164310525
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't repro with either `mindustry` or `mindustry-wayland` on COSMIC DE (IIRC alpha 7), running pipewire with all the compatibility plugins (including JACK), except for 32 bit support not enabled.

```
❯ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.8, NixOS, 25.11 (Xantusia), 25.11.20250728.dc96378`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.29.1`
 - nixpkgs: `/nix/store/fy1zkcaf993w05ylfqx93b27am49i27b-source`
```
