From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nitro: init at 0.3
Date: Tue, 09 Sep 2025 08:46:53 +0000
Message-ID: <441378.rc2332562770@nixpkgs.nixlore.dev>
In-Reply-To: <441378.patch.da83d967c347@nixpkgs.nixlore.dev>
References: <441378@nixpkgs.nixlore.dev> <441378.patch.da83d967c347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441378#discussion_r2332562770
X-GitHub-Login: acid-bong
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

```suggestion
```
it's more or less a default value: https://nixos.org/manual/nixpkgs/unstable/#sec-meta-sourceProvenance
