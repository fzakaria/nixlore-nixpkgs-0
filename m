From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.supabase-functions: init at 2.28.0
Date: Wed, 07 Jan 2026 19:11:30 +0000
Message-ID: <476532.rc2669761606@nixpkgs.nixlore.dev>
In-Reply-To: <476532.patch.6f9df4031e0d@nixpkgs.nixlore.dev>
References: <476532@nixpkgs.nixlore.dev> <476532.patch.6f9df4031e0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476532#discussion_r2669761606
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/supabase-functions/default.nix b/pkgs/development/python-modules/supabase-functions/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  # Upstream tests require Docker-based Supabase Auth integration containers, which are unavailable in the Nix build sandbox.
> +  doCheck = false;
> +
> +  meta = {
> +    description = "Client library for Supabase Functions";
> +    homepage = "https://github.com/supabase/supabase-py";
> +    maintainers = [ ];

I think it would be better if there is maintainer to maintain this module up to date, @Siegema would you be okay to maintain this renamed package as you are the official maintainer for [`supabase-functions`](https://search.nixos.org/packages?channel=25.11&show=python313Packages.supabase-functions&query=supabase-functions) and [`supafunc`](https://search.nixos.org/packages?channel=25.11&show=python313Packages.supafunc&query=supafunc) python module currently?
