From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autobrr: 1.71.0 -> 1.73.0
Date: Sat, 14 Feb 2026 17:33:17 +0000
Message-ID: <490331.rc2807712762@nixpkgs.nixlore.dev>
In-Reply-To: <490331.patch.432467cb9062@nixpkgs.nixlore.dev>
References: <490331@nixpkgs.nixlore.dev> <490331.patch.432467cb9062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490331#discussion_r2807712762
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autobrr/package.nix b/pkgs/by-name/au/autobrr/package.nix
> @@ -57,22 +57,22 @@ let
>      '';
>    };
>  in
> -buildGoModule (finalAttrs: {
> +buildGoModule rec {

`finalAttrs` is preffered.
