From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] culmus-fancy: init at 0.0.20240129.1
Date: Tue, 15 Sep 2026 16:42:44 +0000
Message-ID: <552619.rc4018011990@nixpkgs.nixlore.dev>
In-Reply-To: <552619.patch.eb2178d26027@nixpkgs.nixlore.dev>
References: <552619@nixpkgs.nixlore.dev> <552619.patch.eb2178d26027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552619#discussion_r4018011990
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260915164244.Hms7rUA0Q43td7DoKZslMR9vRWE0dLgMYaV_BgMsG7s@z>

> diff --git a/pkgs/by-name/cu/culmus-fancy/package.nix b/pkgs/by-name/cu/culmus-fancy/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    longDescription = "The Fancy Fonts and Taamey Culmus are maintained independently and not included in the standard Culmus distribution.";
> +    platforms = lib.platforms.all;
> +    license = lib.licenses.gpl2;
> +    sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
> +    maintainers = [ lib.maintainers.ytg123 ];
> +  };
> +
> +  passthru.updateScript = gitUpdater { rev-prefix = "debian/"; };

passthru goes straight before meta
