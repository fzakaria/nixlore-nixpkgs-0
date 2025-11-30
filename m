From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bandcamp-dl: init at 0.0.17
Date: Sun, 30 Nov 2025 18:22:15 +0000
Message-ID: <466547.rc2574444334@nixpkgs.nixlore.dev>
In-Reply-To: <466547.patch.69a3a34adef8@nixpkgs.nixlore.dev>
References: <466547@nixpkgs.nixlore.dev> <466547.patch.69a3a34adef8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466547#discussion_r2574444334
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bandcamp-dl/package.nix b/pkgs/by-name/ba/bandcamp-dl/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Evolution0";
> +    repo = "bandcamp-dl";
> +    rev = "d7b4c4d6e7bfe365ee36514d6c608caf883e4476";
> +    sha256 = "sha256-PNyVEzwRMXE0AtTTg+JyWw6+FSuxobi3orXuxkG0kxw=";
> +  };
> +
> +  pyproject = true;

move this to be immediately below pname/version
