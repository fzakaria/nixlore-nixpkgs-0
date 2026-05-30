From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] online-judge-verify-helper: remove from python3Packages
Date: Sat, 30 May 2026 07:49:00 +0000
Message-ID: <451268.rc3328412400@nixpkgs.nixlore.dev>
In-Reply-To: <451268.patch.025dd7a538e8@nixpkgs.nixlore.dev>
References: <451268@nixpkgs.nixlore.dev> <451268.patch.025dd7a538e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451268#discussion_r3328412400
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/online-judge-verify-helper/package.nix b/pkgs/by-name/on/online-judge-verify-helper/package.nix
> @@ -1,4 +1,61 @@
> [...]
>  }:
> -python3Packages.toPythonApplication python3Packages.online-judge-verify-helper
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "online-judge-verify-helper";
> +  version = "5.6.0";
> +  pyproject = true;
> +  disabled = python3Packages.pythonOlder "3.12";

```suggestion
```
We don't need this attribute since this package is no longer a library."
