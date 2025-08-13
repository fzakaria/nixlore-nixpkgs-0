From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.build123d: init at 0.10.0
Date: Wed, 13 Aug 2025 04:01:20 +0000
Message-ID: <433247.rc2272010936@nixpkgs.nixlore.dev>
In-Reply-To: <433247.patch.a45624c2e224@nixpkgs.nixlore.dev>
References: <433247@nixpkgs.nixlore.dev> <433247.patch.a45624c2e224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433247#discussion_r2272010936
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/build123d/default.nix b/pkgs/development/python-modules/build123d/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +  trianglesolver,
> +}:
> +let
> +  pname = "build123d";
> +  version = "0.9.1";
> +  src = fetchFromGitHub {
> +    owner = "gumyr";
> +    repo = pname;

```suggestion
    repo = "build123d";
```
