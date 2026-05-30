From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] online-judge-verify-helper: remove from python3Packages
Date: Sat, 30 May 2026 07:47:41 +0000
Message-ID: <451268.rc3328410139@nixpkgs.nixlore.dev>
In-Reply-To: <451268.patch.025dd7a538e8@nixpkgs.nixlore.dev>
References: <451268@nixpkgs.nixlore.dev> <451268.patch.025dd7a538e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451268#discussion_r3328410139
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/online-judge-verify-helper/package.nix b/pkgs/by-name/on/online-judge-verify-helper/package.nix
> @@ -1,4 +1,61 @@
>  {
> +  lib,
> +  fetchFromGitHub,
>    python3Packages,
>  }:
> -python3Packages.toPythonApplication python3Packages.online-judge-verify-helper
> +
> +python3Packages.buildPythonApplication rec {

```suggestion
python3Packages.buildPythonApplication (finalAttrs: {
```
We can use the finalAttrs pattern here.
