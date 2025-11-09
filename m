From: "Letgamer" <Letgamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] username-anarchy: 0.5 -> 0.6 and additional fixes and refactoring
Date: Sun, 09 Nov 2025 08:49:18 +0000
Message-ID: <459153.rc2507717854@nixpkgs.nixlore.dev>
In-Reply-To: <459153.rc2507338879@nixpkgs.nixlore.dev>
References: <459153@nixpkgs.nixlore.dev> <459153.rc2507338879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459153#discussion_r2507717854
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/us/username-anarchy/package.nix b/pkgs/by-name/us/username-anarchy/package.nix
> @@ -24,12 +25,22 @@ stdenv.mkDerivation {
> [...]
> -    maintainers = [ maintainers.akechishiro ];
> -    platforms = platforms.unix;
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [
> +      akechishiro
> +      letgamer
> +    ];
> +    platforms = lib.platforms.unix;

we can ofc change it but I would like to point out, that you set it to `lib.platforms.unix`, not me :)
