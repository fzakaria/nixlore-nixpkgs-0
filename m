From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eventstore: 24.10.6 -> 24.10.13
Date: Sun, 26 Oct 2025 12:21:50 +0000
Message-ID: <441004.rc2463767145@nixpkgs.nixlore.dev>
In-Reply-To: <441004.patch.25f3e603abed@nixpkgs.nixlore.dev>
References: <441004@nixpkgs.nixlore.dev> <441004.patch.25f3e603abed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441004#discussion_r2463767145
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ev/eventstore/package.nix b/pkgs/by-name/ev/eventstore/package.nix
> @@ -16,13 +16,13 @@ in
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "EventStore";
>      repo = "EventStore";
>      tag = "v${version}";
> -    hash = "sha256-8/sagvMyJ1/onGMuJ28QLWI5M8dBDWyGOcZKUv3PJsQ=";
> +    hash = "sha256-CeLSj8PMIxGs+0P8IJMA9ojk3MJVhD+mvvFum5T4Pu0=";
>      leaveDotGit = true;

Please add `postFetch` to make the output deterministic...
