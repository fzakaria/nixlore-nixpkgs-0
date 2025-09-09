From: "boomshroom" <boomshroom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nitro: init at 0.3
Date: Tue, 09 Sep 2025 17:40:00 +0000
Message-ID: <441378.rc2334329904@nixpkgs.nixlore.dev>
In-Reply-To: <441378.rc2332562770@nixpkgs.nixlore.dev>
References: <441378@nixpkgs.nixlore.dev> <441378.rc2332562770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441378#discussion_r2334329904
X-GitHub-Login: boomshroom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nitro/package.nix b/pkgs/by-name/ni/nitro/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    mainProgram = "nitro";
> +    description = "Tiny but flexible init system and process supervisor";
> +    homepage = "https://github.com/leahneukirchen/nitro";
> +    changelog = "https://raw.githubusercontent.com/leahneukirchen/nitro/refs/tags/v${version}/NEWS.md";
> +    maintainers = [ lib.maintainers.boomshroom ];
> +    license = lib.licenses.bsd0;
> +    platforms = lib.platforms.unix;
> +    sourceProvenance = [ lib.sourceTypes.fromSource ];

Ah. I saw that source provenance existed, but had never seen it used before and couldn't tell if it had a default or how important it was, so I figured I'd include it just to be safe. I'll remove this line now that you've clarified some things.
