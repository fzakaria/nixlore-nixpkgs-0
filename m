From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpkgconf: 2.5.1 -> 3.0.8
Date: Mon, 27 Jul 2026 06:46:22 +0000
Message-ID: <536486.c5088149467@nixpkgs.nixlore.dev>
In-Reply-To: <536486@nixpkgs.nixlore.dev>
References: <536486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536486#issuecomment-5088149467
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it will be easier to strip the update script or something?  I mean defining it e.g. something like:
```nix
pkgconf-unwrapped = libpkgconf // { passthru = lib.removeAttrs libpkgconf.passthru ["updateScript"]; };
```
