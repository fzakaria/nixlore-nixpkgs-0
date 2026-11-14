From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] playit: init at 2.1.0, nixos/playit: init module
Date: Sat, 14 Nov 2026 06:12:50 +0000
Message-ID: <587981.rc4571874118@nixpkgs.nixlore.dev>
In-Reply-To: <587981.patch.320875c76dee@nixpkgs.nixlore.dev>
References: <587981@nixpkgs.nixlore.dev> <587981.patch.320875c76dee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587981#discussion_r4571874118
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261114061250.Yv1hzPh3vdxmh23qnmtxXTVyxz0nq0HmFX8LuSPQfCQ@z>

> diff --git a/pkgs/by-name/pl/playit/package.nix b/pkgs/by-name/pl/playit/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +  meta = {
> +    mainProgram = "playit-cli";
> +    description = "Tool to expose game servers running on a local machine to the internet";
> +    homepage = "https://github.com/playit-cloud/playit-agent";
> +    changelog = "https://github.com/playit-cloud/playit-agent/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.bsd2;
> +    maintainers = with lib.maintainers; [ pedorich-n ];
> +    platforms = lib.platforms.linux;

Darwin is also supported upstream, but I don't have a Mac to test the package on. If anyone wants to co-maintain and can test on a Mac, please let me know.
