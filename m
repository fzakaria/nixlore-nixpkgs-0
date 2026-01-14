From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.supabase-functions: init at 2.28.0
Date: Wed, 14 Jan 2026 20:49:53 +0000
Message-ID: <476532.rc2692001251@nixpkgs.nixlore.dev>
In-Reply-To: <476532.rc2691899577@nixpkgs.nixlore.dev>
References: <476532@nixpkgs.nixlore.dev> <476532.rc2691899577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476532#discussion_r2692001251
X-GitHub-Login: thunze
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

Yeah, I think it'd be easiest to have the commit where you add yourself as a maintainer in both PRs. Once one PR gets merged, you can remove that commit from the other PR (it will cause a merge conflict, so we won't forget either way).
