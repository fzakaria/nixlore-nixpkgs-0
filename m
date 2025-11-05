From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/pinned: update
Date: Wed, 05 Nov 2025 15:57:32 +0000
Message-ID: <458791.rc2495167348@nixpkgs.nixlore.dev>
In-Reply-To: <458791.rc2494215737@nixpkgs.nixlore.dev>
References: <458791@nixpkgs.nixlore.dev> <458791.rc2494215737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458791#discussion_r2495167348
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/tests/manpage-urls.nix b/doc/tests/manpage-urls.nix
> @@ -2,12 +2,12 @@
> [...]
> -  invalidateFetcherByDrvHash,
> +  testers,
>    cacert,
>    python3,
>  }:
>  
> -invalidateFetcherByDrvHash (
> +testers.invalidateFetcherByDrvHash (

Excellent!
