From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-pgrx: 0.17.0 -> 0.18.0
Date: Tue, 19 May 2026 10:20:50 +0000
Message-ID: <521862.rc3265521237@nixpkgs.nixlore.dev>
In-Reply-To: <521862.patch.3ed3a6889f2e@nixpkgs.nixlore.dev>
References: <521862@nixpkgs.nixlore.dev> <521862.patch.3ed3a6889f2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521862#discussion_r3265521237
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-pgrx/default.nix b/pkgs/development/tools/rust/cargo-pgrx/default.nix
> @@ -39,7 +39,7 @@ let
>  
>        checkFlags = [
>          # requires pgrx to be properly initialized with cargo pgrx init
> -        "--skip=command::schema::tests::test_parse_managed_postmasters"

This is still required for all the older pinned versions.
