From: "threadexio" <threadexio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] fabric-servers: init at 1.14-1.21.7
Date: Tue, 15 Jul 2025 07:47:36 +0000
Message-ID: <425221.rc2206705062@nixpkgs.nixlore.dev>
In-Reply-To: <425221.rc2206502020@nixpkgs.nixlore.dev>
References: <425221@nixpkgs.nixlore.dev> <425221.rc2206502020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425221#discussion_r2206705062
X-GitHub-Login: threadexio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fabric-servers/derivation.nix b/pkgs/games/fabric-servers/derivation.nix
> @@ -0,0 +1,63 @@
> [...]
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm644 $src $out/lib/fabric/server.jar
> +
> +    makeWrapper ${getExe jre} "$out/bin/minecraft-server" \

Commit https://github.com/NixOS/nixpkgs/pull/425221/commits/a3506c35a087773c3d0cd87e46be2d10dd8c55e2 fixes this.
