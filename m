From: "ZainKergaye" <ZainKergaye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waypaper-engine: init at 3.0.0
Date: Sun, 21 Jun 2026 22:25:16 +0000
Message-ID: <527401.rc3449151197@nixpkgs.nixlore.dev>
In-Reply-To: <527401.rc3408577435@nixpkgs.nixlore.dev>
References: <527401@nixpkgs.nixlore.dev> <527401.rc3408577435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527401#discussion_r3449151197
X-GitHub-Login: ZainKergaye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waypaper-engine/package.nix b/pkgs/by-name/wa/waypaper-engine/package.nix
> @@ -0,0 +1,139 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir $out
> +    mkdir -p $out/bin $out/share/applications $out/libexec/waypaper-engine/apps/desktop
> +
> +    cp -r node_modules $out/libexec/waypaper-engine

I think so
