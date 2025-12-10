From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.crowbar: 0.2.1 -> 0.2.2
Date: Wed, 10 Dec 2025 10:00:59 +0000
Message-ID: <468998.rc2605978036@nixpkgs.nixlore.dev>
In-Reply-To: <468998.patch.4c8359600bbc@nixpkgs.nixlore.dev>
References: <468998@nixpkgs.nixlore.dev> <468998.patch.4c8359600bbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468998#discussion_r2605978036
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/crowbar/default.nix b/pkgs/development/ocaml-modules/crowbar/default.nix
> @@ -14,24 +13,21 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "stedolan";
> -    repo = pname;
> -    rev = "v${version}";
> -    sha256 = "sha256-0jjwiOZ9Ut+dv5Iw4xNvf396WTehT1VClxY9VHicw4U=";
> +    repo = "crowbar";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
