From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.dedupe: init at 3.0.3
Date: Sun, 26 Oct 2025 02:25:03 +0000
Message-ID: <453792.rc2463162161@nixpkgs.nixlore.dev>
In-Reply-To: <453792.patch.25b4acf2eacd@nixpkgs.nixlore.dev>
References: <453792@nixpkgs.nixlore.dev> <453792.patch.25b4acf2eacd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453792#discussion_r2463162161
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/affinegap/default.nix b/pkgs/development/python-modules/affinegap/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  pythonImportsCheck = [
> +    "affinegap"
> +  ];
> +
> +  meta = {
> +    description = "Cython implementation of the affine gap string distance";
> +    homepage = "https://github.com/dedupeio/affinegap";
> +    changelog = "https://github.com/dedupeio/affinegap/releases/tag/v${version}";

```suggestion
    changelog = "https://github.com/dedupeio/affinegap/releases/tag/${src.tag}";
```
