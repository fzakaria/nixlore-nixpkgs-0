From: "Ezjfc" <Ezjfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] animdustry: init at 1.2-unstable-2025-09-18
Date: Thu, 26 Mar 2026 09:10:45 +0000
Message-ID: <436806.rc2993428576@nixpkgs.nixlore.dev>
In-Reply-To: <436806.rc2991804024@nixpkgs.nixlore.dev>
References: <436806@nixpkgs.nixlore.dev> <436806.rc2991804024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436806#discussion_r2993428576
X-GitHub-Login: Ezjfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/animdustry/fau.nix b/pkgs/by-name/an/animdustry/fau.nix
> @@ -0,0 +1,18 @@
> [...]
> +    repo = "fau";
> +    rev = "73f5fdb8e90cc95073e427c9403b8fa360846620";
> +    hash = "sha256-o0TaySlfc1+OPXfemFLb4Mi/gg41SGY7CmkqfhVyrF0=";
> +    fetchSubmodules = true;
> +  };
> +
> +  lockFile = ./lock.json;
> +}

Fau has both MIT and GPL-3.0:
- https://github.com/Anuken/fau/blob/81b47e746d65cad0d41dd70bb2fa747d25546e66/fau.nimble#L4
- https://github.com/Anuken/fau/blob/81b47e746d65cad0d41dd70bb2fa747d25546e66/src/fau/tools/fauproject.nim#L179

Should I include both `gpl3Only` and `mit` in the list? The repository does not have a main LICENSE file.
