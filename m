From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] television: add wrapper helper
Date: Wed, 10 Sep 2025 21:16:01 +0000
Message-ID: <438728.rc2337932506@nixpkgs.nixlore.dev>
In-Reply-To: <438728.rc2337213827@nixpkgs.nixlore.dev>
References: <438728@nixpkgs.nixlore.dev> <438728.rc2337213827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438728#discussion_r2337932506
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/television/wrapper.nix b/pkgs/by-name/te/television/wrapper.nix
> @@ -0,0 +1,33 @@
> [...]
> +      longDescription
> +      homepage
> +      changelog
> +      license
> +      mainProgram
> +      maintainers
> +      ;
> +  };

Also broken would be fine since the unwrapped package would still be caught, and teams would still be on the unwrapped. This is for downstream use primarily and would never be seen anywhere in docs. The main thing meta should have is `mainProgram` in this case, and pos is good to not override.
