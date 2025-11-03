From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.directories: 0.6 -> 0.7
Date: Mon, 03 Nov 2025 14:35:57 +0000
Message-ID: <458098.rc2486703272@nixpkgs.nixlore.dev>
In-Reply-To: <458098.patch.f3eb29e4be6f@nixpkgs.nixlore.dev>
References: <458098@nixpkgs.nixlore.dev> <458098.patch.f3eb29e4be6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458098#discussion_r2486703272
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/directories/default.nix b/pkgs/development/ocaml-modules/directories/default.nix
> @@ -5,17 +5,17 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "OCamlPro";
> -    repo = pname;
> -    tag = version;
> -    hash = "sha256-c/9ChiSODD1K7YsMj65tjErAwXeWvEQ8BkAcUvsr19c=";
> +    repo = "directories";
> +    tag = "${finalAttrs.version}";

```suggestion
    tag = finalAttrs.version;
```
