From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ladybird: 0-unstable-2026-06-05 -> 0-unstable-2026-09-18, pdfjs: init at 6.3.289, skia: 144-unstable-2025-12-02 -> 148-unstable-2026-04-14
Date: Sun, 20 Sep 2026 09:34:43 +0000
Message-ID: <562350.rc4056634529@nixpkgs.nixlore.dev>
In-Reply-To: <562350.rc4053786457@nixpkgs.nixlore.dev>
References: <562350@nixpkgs.nixlore.dev> <562350.rc4053786457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562350#discussion_r4056634529
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdfjs/package.nix b/pkgs/by-name/pd/pdfjs/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/share/pdfjs
> +    cp -r build web LICENSE $out/share/pdfjs/
> +    runHook postInstall
> +  '';

Done
