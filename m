From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yosys: refactor
Date: Wed, 12 Aug 2026 15:03:59 +0000
Message-ID: <551816.rc3767626809@nixpkgs.nixlore.dev>
In-Reply-To: <551816.patch.a9d8fec5e868@nixpkgs.nixlore.dev>
References: <551816@nixpkgs.nixlore.dev> <551816.patch.a9d8fec5e868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551816#discussion_r3767626809
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/yosys/package.nix b/pkgs/by-name/yo/yosys/package.nix

```suggestion
     --replace-fail 'SHELL := /usr/bin/env bash' 'SHELL := ${stdenv.shell}'
   ''
   # these plugin tests only work against the installed output, so skip them.
   + ''
   rm tests/various/plugin.sh tests/various/ezcmdline_plugin.sh
```
nit
