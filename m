From: "rpqt" <rpqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rayfish: init at 0.5.21
Date: Tue, 15 Sep 2026 21:27:56 +0000
Message-ID: <561773.rc4020374228@nixpkgs.nixlore.dev>
In-Reply-To: <561773.patch.b4b17d127a68@nixpkgs.nixlore.dev>
References: <561773@nixpkgs.nixlore.dev> <561773.patch.b4b17d127a68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561773#discussion_r4020374228
X-GitHub-Login: rpqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rayfish/package.nix b/pkgs/by-name/ra/rayfish/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +  '';
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "Person to person (P2P) mesh VPN powered by Iroh";

"Peer-to-peer" would be better
