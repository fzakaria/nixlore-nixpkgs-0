From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] olaris-server: unbreak by bumping to latest HEAD
Date: Thu, 15 Jan 2026 08:33:58 +0000
Message-ID: <480201.rc2693440592@nixpkgs.nixlore.dev>
In-Reply-To: <480201.patch.ce7777efee30@nixpkgs.nixlore.dev>
References: <480201@nixpkgs.nixlore.dev> <480201.patch.ce7777efee30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480201#discussion_r2693440592
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/olaris-server/package.nix b/pkgs/by-name/ol/olaris-server/package.nix
> @@ -58,8 +58,6 @@ buildGoModule rec {
>    '';
>  
>    meta = {
> -    # Marked broken 2025-11-28 because it has failed on Hydra for at least one year.
> -    broken = true;

Let's not revive the package, when it was broken for more than a year already - nobody is using it for sure. We can remove it.
