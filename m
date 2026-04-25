From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuple: init at 3.2.0
Date: Sat, 25 Apr 2026 13:22:14 +0000
Message-ID: <495506.rc3141988112@nixpkgs.nixlore.dev>
In-Reply-To: <495506.rc3114482862@nixpkgs.nixlore.dev>
References: <495506@nixpkgs.nixlore.dev> <495506.rc3114482862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495506#discussion_r3141988112
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuple/update.sh b/pkgs/by-name/tu/tuple/update.sh
> @@ -0,0 +1,111 @@
> +#!/usr/bin/env nix-shell
> +#! nix-shell -i bash --pure -p cacert curl jq nix xq-xml

The script fails without it, am I missing something else?

```console
$ pkgs/by-name/tu/tuple/update.sh
pkgs/by-name/tu/tuple/update.sh: line 26: nix-prefetch-url: command not found
```
