From: "Nanamiiiii" <Nanamiiiii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tcardgen: init at v0.10.0
Date: Fri, 16 Jan 2026 05:23:19 +0000
Message-ID: <480053.rc2696980507@nixpkgs.nixlore.dev>
In-Reply-To: <480053.rc2696898823@nixpkgs.nixlore.dev>
References: <480053@nixpkgs.nixlore.dev> <480053.rc2696898823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480053#discussion_r2696980507
X-GitHub-Login: Nanamiiiii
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

removed.
