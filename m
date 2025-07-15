From: "threadexio" <threadexio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] fabric-servers: init at 1.14-1.21.7
Date: Tue, 15 Jul 2025 07:44:11 +0000
Message-ID: <425221.rc2206694946@nixpkgs.nixlore.dev>
In-Reply-To: <425221.rc2206501022@nixpkgs.nixlore.dev>
References: <425221@nixpkgs.nixlore.dev> <425221.rc2206501022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425221#discussion_r2206694946
X-GitHub-Login: threadexio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fabric-servers/derivation.nix b/pkgs/games/fabric-servers/derivation.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +    inherit (final) url hash;
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  dontUnpack = true;
> +  dontBuild = true;

Alright, good to know. Commit https://github.com/NixOS/nixpkgs/pull/425221/commits/f163aa57cc45d26b8c41a7ce3dde5804eaab6111 removes the `dontBuild`.
