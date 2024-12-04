From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python313Packages.{vapoursynth-havsfunc,vsjetpack,jetpytools},vapoursynth-{akarin,zip}: init
Date: Wed, 04 Dec 2024 09:31:27 +0000
Message-ID: <331833.rc1869061481@nixpkgs.nixlore.dev>
In-Reply-To: <331833.r2477836392@nixpkgs.nixlore.dev>
References: <331833@nixpkgs.nixlore.dev> <331833.r2477836392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331833#discussion_r1869061481
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ak/akarin-expr/package.nix b/pkgs/by-name/ak/akarin-expr/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    rev = "6d7c733b3014a42be75299427b5c35f56f02a47a";
> +    hash = "sha256-MlQ0iOYPMAGttOVD2yF4kyZE+cpQ240DC2TBJY8/pH4=";
> +  };
> +
> +  nativeBuildInputs = [
> +    meson
> +    pkg-config
> +    ninja

```suggestion
    ninja
    llvm_18
```
