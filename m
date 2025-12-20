From: "koibtw" <koibtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargotom: init at 2.3.13
Date: Sat, 20 Dec 2025 00:37:23 +0000
Message-ID: <472182.rc2636640279@nixpkgs.nixlore.dev>
In-Reply-To: <472182.patch.2aa62b005f58@nixpkgs.nixlore.dev>
References: <472182@nixpkgs.nixlore.dev> <472182.patch.2aa62b005f58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472182#discussion_r2636640279
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargotom/package.nix b/pkgs/by-name/ca/cargotom/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "cargotom";
> +  version = "2.3.13";
> +
> +  src = fetchFromGitHub {
> +    owner = "frederik-uni";
> +    repo = "cargotom";
> +    tag = finalAttrs.version;

```suggestion
    rev = "c55177d35cb6db05a52f4af6bf6836fd2f99035f"; # updated license, child to the tag commit
```
