From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxbox: init at 3.0.1
Date: Sat, 28 Feb 2026 18:06:16 +0000
Message-ID: <490382.rc2867723131@nixpkgs.nixlore.dev>
In-Reply-To: <490382.patch.8451acab4f07@nixpkgs.nixlore.dev>
References: <490382@nixpkgs.nixlore.dev> <490382.patch.8451acab4f07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490382#discussion_r2867723131
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuxbox/package.nix b/pkgs/by-name/tu/tuxbox/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    repo = "tuxbox";
> +    rev = "67e38741d1951267902cdb0583e7708a19571aa0";
> +    hash = "sha256-/faAuCUkQfCYArCijU1B+7ux5/p/MHdf1G9yRSVQtFc=";
> +  };
> +
> +  build-system = [ python313Packages.setuptools ];
> +
> +  dependencies = with python313Packages; [

```suggestion
  build-system = [ python3Packages.setuptools ];

  dependencies = with python3Packages; [
```
