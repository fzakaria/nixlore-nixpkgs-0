From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slimserver: fix perl 5.42 runtime compatibility
Date: Tue, 06 Jan 2026 13:38:26 +0000
Message-ID: <477286.rc2664958468@nixpkgs.nixlore.dev>
In-Reply-To: <477286.rc2664143175@nixpkgs.nixlore.dev>
References: <477286@nixpkgs.nixlore.dev> <477286.rc2664143175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477286#discussion_r2664958468
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slimserver/package.nix b/pkgs/by-name/sl/slimserver/package.nix
> @@ -99,12 +99,13 @@ perlPackages.buildPerlPackage rec {
> [...]
> +      MROCompat
>        NetHTTP
>        NetHTTPSNB
>        PathClass
>        ProcBackground
>        # SQLAbstract # DBI Exception: DBD::SQLite::db prepare_cached failed: no such function: ARRAY
> -      SQLAbstractLimit
> +      # SQLAbstractLimit

I thought this could be covered by the comment in the line above. It's the exact same error and a related package. Thoughts?
