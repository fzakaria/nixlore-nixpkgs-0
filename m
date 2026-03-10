From: "lucperkins" <lucperkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_search: 0.21.8 -> 0.21.13
Date: Tue, 10 Mar 2026 18:15:28 +0000
Message-ID: <497712.rc2913597932@nixpkgs.nixlore.dev>
In-Reply-To: <497712.rc2905403742@nixpkgs.nixlore.dev>
References: <497712@nixpkgs.nixlore.dev> <497712.rc2905403742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497712#discussion_r2913597932
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pg_search.nix b/pkgs/servers/sql/postgresql/ext/pg_search.nix
> @@ -50,16 +50,16 @@ let
> [...]
> +  version = "0.21.13";
>  
>    src = fetchFromGitHub {
>      owner = "paradedb";
>      repo = "paradedb";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-gvQOfyFU8SVtAJTGw0EuRatfDVZRqpv7WhIqYYZYbgc=";
> +    hash = "sha256-URV3/N3Q4Pc6FWLnfkVSs4OfE35xKAb0ew0lrrogH+4=";

Yeah, my bad, I was a bit distracted with something else when I was poking at this before. All indications are that this should work now.
