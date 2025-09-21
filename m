From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: remove optional builtins prefixes from prelude functions
Date: Sun, 21 Sep 2025 02:08:18 +0000
Message-ID: <444432.rc2365899255@nixpkgs.nixlore.dev>
In-Reply-To: <444432.patch.dec908b169b2@nixpkgs.nixlore.dev>
References: <444432@nixpkgs.nixlore.dev> <444432.patch.dec908b169b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444432#discussion_r2365899255
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/utils.nix b/ci/eval/compare/utils.nix
> @@ -66,7 +66,7 @@ rec {
>    */
>    convertToPackagePlatformAttrs =
>      packagePlatformPaths:
> -    builtins.filter (x: x != null) (builtins.map convertToPackagePlatformAttr packagePlatformPaths);
> +    builtins.filter (x: x != null) (map convertToPackagePlatformAttr packagePlatformPaths);

Is the first built-ins call kept intentionally?
