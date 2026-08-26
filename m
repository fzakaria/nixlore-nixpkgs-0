From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulumi-java: init at 1.36.2
Date: Wed, 26 Aug 2026 17:34:32 +0000
Message-ID: <556656.rc3865202027@nixpkgs.nixlore.dev>
In-Reply-To: <556656.patch.984219c52788@nixpkgs.nixlore.dev>
References: <556656@nixpkgs.nixlore.dev> <556656.patch.984219c52788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556656#discussion_r3865202027
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-java/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-java/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "pulumi";
> +    repo = "pulumi-java";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-y7gaZerDYfD+t2xMK3Iw9q8v3MRdIZMt2/KEnpEj/l8=";
> +    fetchSubmodules = true;
> +  };
> +

```suggestion

  __structuredAttrs = true;

```
We try to add this to all new packages.
