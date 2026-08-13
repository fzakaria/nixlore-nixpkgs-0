From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] photogimp: init at 3.1
Date: Thu, 13 Aug 2026 22:13:58 +0000
Message-ID: <551111.rc3779515070@nixpkgs.nixlore.dev>
In-Reply-To: <551111.patch.5a9ff9f29922@nixpkgs.nixlore.dev>
References: <551111@nixpkgs.nixlore.dev> <551111.patch.5a9ff9f29922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551111#discussion_r3779515070
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/photogimp/package.nix b/pkgs/by-name/ph/photogimp/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "photogimp";
> +  version = "3.1";
> +  src = fetchFromGitHub {
> +    owner = "Diolinux";
> +    repo = "PhotoGIMP";
> +    rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```
Since a tag is available, we might as well use it.
