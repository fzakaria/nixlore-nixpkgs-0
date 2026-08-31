From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ginkgo: 2.28.1 -> 2.32.1
Date: Mon, 31 Aug 2026 20:15:48 +0000
Message-ID: <554343.rc3898010799@nixpkgs.nixlore.dev>
In-Reply-To: <554343.patch.ea3568b60407@nixpkgs.nixlore.dev>
References: <554343@nixpkgs.nixlore.dev> <554343.patch.ea3568b60407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554343#discussion_r3898010799
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/ginkgo/package.nix b/pkgs/by-name/gi/ginkgo/package.nix
> @@ -2,31 +2,22 @@
> [...]
>    pname = "ginkgo";
> -  version = "2.28.1";
> +  version = "2.32.1";
>  
>    src = fetchFromGitHub {
>      owner = "onsi";
>      repo = "ginkgo";
>      rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
nit
