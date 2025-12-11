From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bob-nvim: init at 4.1.6
Date: Thu, 11 Dec 2025 20:52:16 +0000
Message-ID: <469880.rc2612030431@nixpkgs.nixlore.dev>
In-Reply-To: <469880.patch.24392eba9897@nixpkgs.nixlore.dev>
References: <469880@nixpkgs.nixlore.dev> <469880.patch.24392eba9897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469880#discussion_r2612030431
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bob-nvim/package.nix b/pkgs/by-name/bo/bob-nvim/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "bob";
> +  version = "4.1.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "MordechaiHadad";
> +    repo = "bob";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
https://github.com/NixOS/nixpkgs/blob/b7da1723356bf97098dc5fd2e86d9a4db43cddaa/doc/build-helpers/fetchers.chapter.md?plain=1#L770-L771
