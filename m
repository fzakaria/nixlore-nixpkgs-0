From: "Macbucheron1" <Macbucheron1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.supabase-functions: init at 2.28.0
Date: Wed, 14 Jan 2026 20:46:30 +0000
Message-ID: <476532.rc2691991879@nixpkgs.nixlore.dev>
In-Reply-To: <476532.rc2691899577@nixpkgs.nixlore.dev>
References: <476532@nixpkgs.nixlore.dev> <476532.rc2691899577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476532#discussion_r2691991879
X-GitHub-Login: Macbucheron1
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

I also did this [PR](https://github.com/NixOS/nixpkgs/pull/476518) where I added my self to the maintainer-list. Do I just add myself twice ?
