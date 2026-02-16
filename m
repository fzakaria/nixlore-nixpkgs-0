From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tcia-utils: init at 3.2.1
Date: Mon, 16 Feb 2026 19:07:30 +0000
Message-ID: <491065.rc2813740037@nixpkgs.nixlore.dev>
In-Reply-To: <491065.patch.9727939258f4@nixpkgs.nixlore.dev>
References: <491065@nixpkgs.nixlore.dev> <491065.patch.9727939258f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491065#discussion_r2813740037
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tcia-utils/default.nix b/pkgs/development/python-modules/tcia-utils/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  src = fetchPypi {
> +    pname = "tcia_utils";
> +    inherit version;
> +    hash = "sha256-1ct1hO8egEc0KNtYju5wswlcn5+p9Z+atlztBde3duE=";
> +  };
> +
> +  nativeBuildInputs = [

```suggestion
  build-system = [
```
