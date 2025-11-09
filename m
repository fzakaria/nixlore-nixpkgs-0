From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] username-anarchy: 0.5 -> 0.6 and additional fixes and refactoring
Date: Sun, 09 Nov 2025 11:17:54 +0000
Message-ID: <459153.rc2507902773@nixpkgs.nixlore.dev>
In-Reply-To: <459153.rc2507338879@nixpkgs.nixlore.dev>
References: <459153@nixpkgs.nixlore.dev> <459153.rc2507338879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459153#discussion_r2507902773
X-GitHub-Login: AkechiShiro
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

Oh my bad then, it is my mistake, I did learn a little more in between (especially that testing should be done more rigourously), I should have been more careful, I could test it on MacOS but I will need time.

I put it in the past because I was like Ruby runs fine on MacOS.
