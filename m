From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] visusort: init at 0-unstable-2025-09-02
Date: Sat, 16 Aug 2025 03:21:34 +0000
Message-ID: <433963.rc2280206984@nixpkgs.nixlore.dev>
In-Reply-To: <433963.rc2278852550@nixpkgs.nixlore.dev>
References: <433963@nixpkgs.nixlore.dev> <433963.rc2278852550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433963#discussion_r2280206984
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/visusort/package.nix b/pkgs/by-name/vi/visusort/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -D main $out/bin/${finalAttrs.meta.mainProgram}-cli
> +    install -Dm644 visusort.py -t $out/lib

I haven’t seen a document like this before. It’s fine if you want to keep it this.
