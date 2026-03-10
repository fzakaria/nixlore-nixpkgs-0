From: "lucperkins" <lucperkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_search: 0.21.8 -> 0.21.13
Date: Tue, 10 Mar 2026 14:46:58 +0000
Message-ID: <497712.rc2912314731@nixpkgs.nixlore.dev>
In-Reply-To: <497712.rc2905403742@nixpkgs.nixlore.dev>
References: <497712@nixpkgs.nixlore.dev> <497712.rc2905403742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497712#discussion_r2912314731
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

Can you try again with the change I just pushed? I wonder if the upstream project replaced the tag.
