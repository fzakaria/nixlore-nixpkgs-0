From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_w3m:_0.5.3+git20230121_=E2=86=92_0.5.4;_add_toa?= =?utf-8?q?stal_to_maintainers?=
Date: Sun, 03 Aug 2025 11:07:23 +0000
Message-ID: <430585.rc2249928491@nixpkgs.nixlore.dev>
In-Reply-To: <430585.patch.76d0ab5d7479@nixpkgs.nixlore.dev>
References: <430585@nixpkgs.nixlore.dev> <430585.patch.76d0ab5d7479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430585#discussion_r2249928491
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/w3/w3m/package.nix b/pkgs/by-name/w3/w3m/package.nix
> @@ -40,13 +40,13 @@ let
> [...]
> +  version = "0.5.4";
>  
> -  src = fetchFromGitHub {
> -    owner = "tats";
> +  src = fetchFromSourcehut {
> +    owner = "~rkta";
>      repo = "w3m";
>      rev = "v${version}";

Could you please change `rev` to `tag`, please?

```suggestion
    tag = "v${version}";
```

It is now recommended to use tag directly: https://github.com/NixOS/nixpkgs/pull/355973
