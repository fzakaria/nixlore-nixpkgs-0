From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lndinit: 0.1.22-beta -> 0.1.38-beta
Date: Fri, 09 Oct 2026 08:56:00 +0000
Message-ID: <571891.rc4228385257@nixpkgs.nixlore.dev>
In-Reply-To: <571891@nixpkgs.nixlore.dev>
References: <571891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571891#discussion_r4228385257
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ln/lndinit/util/update-common.sh b/pkgs/by-name/ln/lndinit/util/update-common.sh
> @@ -0,0 +1,86 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p coreutils curl jq common-updater-scripts dotnet-sdk_8 git gnupg

I don't think we need dotnet-sdk

```suggestion
#!nix-shell -i bash -p coreutils curl jq common-updater-scripts git gnupg
```
