From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rux: init at 0.3.0
Date: Sun, 05 Jul 2026 15:40:28 +0000
Message-ID: <538690.rc3525159907@nixpkgs.nixlore.dev>
In-Reply-To: <538690@nixpkgs.nixlore.dev>
References: <538690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538690#discussion_r3525159907
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rux/default.nix b/pkgs/development/compilers/rux/default.nix
> @@ -0,0 +1,56 @@
> +{
> +  lib,
> +  llvmPackages_latest,

```suggestion
  llvmPackages_22,
```
`_latest` is an alias for nixpkgs users, it is not usable in nixpkgs itself.
