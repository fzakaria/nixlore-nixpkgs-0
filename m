From: "steelman" <steelman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/xserver: `xserver.nix` doesn't enable any window manager by default
Date: Thu, 19 Mar 2026 16:22:30 +0000
Message-ID: <501127.c4091427314@nixpkgs.nixlore.dev>
In-Reply-To: <501127@nixpkgs.nixlore.dev>
References: <501127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501127#issuecomment-4091427314
X-GitHub-Login: steelman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lightdm did its best, but there was no default session (`default.desktop` see above) for it to start. The `/nix/store/*-desktops/share/xsessions/` directory was completely empty.

EDIT: in fact there was something off, as after every failed log in attempt lightdm spawned an additional child process, but of course it was more or less an effect of the problem not its cause.
