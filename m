From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] serverpod_cli: init at 3.3.1
Date: Fri, 13 Feb 2026 14:34:54 +0000
Message-ID: <487828.rc2804532947@nixpkgs.nixlore.dev>
In-Reply-To: <487828.patch.edb06beb6ea3@nixpkgs.nixlore.dev>
References: <487828@nixpkgs.nixlore.dev> <487828.patch.edb06beb6ea3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487828#discussion_r2804532947
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/serverpod_cli/update.sh b/pkgs/by-name/se/serverpod_cli/update.sh

```suggestion
#!nix-shell -I nixpkgs=./. -i bash -p coreutils jq yq-go git nix-prefetch-github common-updater-scripts dart
#shellcheck shell=bash
```

1. A small issue can be caused if nixpkgs isn't defined.
2. Make sure the shell is bash.
