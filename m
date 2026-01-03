From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.supabase-auth: init at 2.28.0
Date: Sat, 03 Jan 2026 22:49:02 +0000
Message-ID: <476518.rc2659194222@nixpkgs.nixlore.dev>
In-Reply-To: <476518.patch.6cda949dc25c@nixpkgs.nixlore.dev>
References: <476518@nixpkgs.nixlore.dev> <476518.patch.6cda949dc25c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476518#discussion_r2659194222
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/supabase-auth/default.nix b/pkgs/development/python-modules/supabase-auth/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  pydantic,
> +  pyjwt,
> +  typing-extensions,
> +  uv-build,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "supabase_auth";

Please use `pname = "supabase-auth";` and do `pname = "supabase_auth"` in `fetchPypi
