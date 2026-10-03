From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rayfish: init at 0.5.21
Date: Sat, 03 Oct 2026 18:06:01 +0000
Message-ID: <561773.rc4174249407@nixpkgs.nixlore.dev>
In-Reply-To: <561773.patch.b4b17d127a68@nixpkgs.nixlore.dev>
References: <561773@nixpkgs.nixlore.dev> <561773.patch.b4b17d127a68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561773#discussion_r4174249407
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rayfish/package.nix b/pkgs/by-name/ra/rayfish/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "Peer to peer (P2P) mesh VPN powered by Iroh";
> +    longDescription = ''

We do not want to collect a big part of the upstream markdown readme here.
