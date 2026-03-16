From: "Pivok7" <Pivok7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bandcamp-dl: init at 0.0.17
Date: Mon, 16 Mar 2026 15:51:17 +0000
Message-ID: <466547.rc2941286558@nixpkgs.nixlore.dev>
In-Reply-To: <466547.rc2940482656@nixpkgs.nixlore.dev>
References: <466547@nixpkgs.nixlore.dev> <466547.rc2940482656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466547#discussion_r2941286558
X-GitHub-Login: Pivok7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bandcamp-dl/package.nix b/pkgs/by-name/ba/bandcamp-dl/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +      src = fetchFromGitHub {
> +        owner = "mozilla";
> +        repo = "unicode-slugify";
> +        rev = "74d175dd4c9d21b1586842a3909118c7ec58f4ce";
> +        hash = "sha256-m67ZvXr/iDOWL8UcRbKGWIw+zvV1WCUjMc3Y2hvzY0E=";
> +      };
> +
> +      propagatedBuildInputs = with python3Packages; [

unicode-slugify got deprecated in nixpkgs some time ago but this project still depends on it so i don't think it's a good idea
