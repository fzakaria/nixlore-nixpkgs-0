From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fetchurl: builder.sh: handle `urls` as a Bash array
Date: Thu, 18 Dec 2025 12:24:56 +0000
Message-ID: <471851.rc2630857114@nixpkgs.nixlore.dev>
In-Reply-To: <471851.rc2630716390@nixpkgs.nixlore.dev>
References: <471851@nixpkgs.nixlore.dev> <471851.rc2630716390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471851#discussion_r2630857114
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
> @@ -35,6 +35,18 @@ let
>    # "gnu", etc.).
>    sites = builtins.attrNames mirrors;
>  
> +  resolveUrl =

I force-pushed a formatting fix for this[^1] and dropped a redundant line[^2].

[^1]: My suggestion had blank lines with trailing whitespace.
[^2]: The "error is thrown" scenario was mentioned twice.
