From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtk-nocsd: create package and add mrbananaegg as maintainer
Date: Sun, 27 Sep 2026 15:40:23 +0000
Message-ID: <492094.rc4115940968@nixpkgs.nixlore.dev>
In-Reply-To: <492094.patch.1c578d770487@nixpkgs.nixlore.dev>
References: <492094@nixpkgs.nixlore.dev> <492094.patch.1c578d770487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492094#discussion_r4115940968
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gt/gtk-nocsd/package.nix b/pkgs/by-name/gt/gtk-nocsd/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    owner = "MorsMortium";
> +    repo = "GTK-NoCSD";
> +    rev = version;
> +    hash = "sha256-ZFKTHPolSMWQd03LzHB/n6SdvNQy+NBRAxMQLGgZNOg=";
> +  };
> +
> +  nativeBuildInputs = [
> +    patchelf

```suggestion
```
already in stdenv
