From: "MarkusZoppelt" <MarkusZoppelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hunk: init at 0.16.0
Date: Fri, 08 May 2026 14:24:17 +0000
Message-ID: <517626.rc3209301920@nixpkgs.nixlore.dev>
In-Reply-To: <517626.rc3208420382@nixpkgs.nixlore.dev>
References: <517626@nixpkgs.nixlore.dev> <517626.rc3208420382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517626#discussion_r3209301920
X-GitHub-Login: MarkusZoppelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/hunk/package.nix b/pkgs/by-name/hu/hunk/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  dontBuild = true;
> +  dontConfigure = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin
> +    install -m755 bin/hunk $out/bin/hunk

included now, as proposed by your comment above, thanks!
