From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium: fails to use hardware accel / gpu on Wayland in NixOS 25.11
Date: Thu, 07 Aug 2025 05:11:11 +0000
Message-ID: <431637.c3162502151@nixpkgs.nixlore.dev>
In-Reply-To: <431637@nixpkgs.nixlore.dev>
References: <431637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431637#issuecomment-3162502151
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like you have multiple GPUs so maybe you are also hit by https://github.com/NixOS/nixpkgs/issues/382612 (you can check by trying [latest chrome versions (version >140) which has the bug fix](https://github.com/nix-community/browser-previews)  or disable one of your GPU)

If that doesn't help can you share detail of your hardware setup, wayland compositor, chrome command line flags, etc
