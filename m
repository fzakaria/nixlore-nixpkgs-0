From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tcardgen: init at v0.10.0
Date: Fri, 16 Jan 2026 04:49:35 +0000
Message-ID: <480053.rc2696898823@nixpkgs.nixlore.dev>
In-Reply-To: <480053.patch.3b24a2eb54b3@nixpkgs.nixlore.dev>
References: <480053@nixpkgs.nixlore.dev> <480053.patch.3b24a2eb54b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480053#discussion_r2696898823
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tc/tcardgen/package.nix b/pkgs/by-name/tc/tcardgen/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  meta = {
> +    description = "TwitterCard(OGP) image generator for Hugo posts.";
> +    homepage = "https://github.com/Ladicle/tcardgen";
> +    license = lib.licenses.mit;
> +    mainProgram = "tcardgen";
> +    maintainers = with lib.maintainers; [ nanamiiiii ];
> +    platforms = lib.platforms.all;

```suggestion
```
