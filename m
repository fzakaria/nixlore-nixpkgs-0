From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo-lts: fix check failure
Date: Thu, 23 Oct 2025 15:37:01 +0000
Message-ID: <454941.rc2455659925@nixpkgs.nixlore.dev>
In-Reply-To: <454941.patch.e1fcdad92436@nixpkgs.nixlore.dev>
References: <454941@nixpkgs.nixlore.dev> <454941.patch.e1fcdad92436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454941#discussion_r2455659925
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/forgejo/generic.nix b/pkgs/by-name/fo/forgejo/generic.nix
> @@ -52,7 +53,7 @@ let
>      '';
>    };
>  in
> -buildGoModule rec {
> +buildGoModule (finalAttrs: {

Migrating to `finalAttrs` is unrelated to the fix and also just incomplete.

Please drop this or move it into a separate commit.
