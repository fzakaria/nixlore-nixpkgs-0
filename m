From: "ad-si" <ad-si@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] woxi: init at 0.3.0
Date: Fri, 17 Jul 2026 07:47:21 +0000
Message-ID: <542702.rc3601333745@nixpkgs.nixlore.dev>
In-Reply-To: <542702.rc3598939482@nixpkgs.nixlore.dev>
References: <542702@nixpkgs.nixlore.dev> <542702.rc3598939482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542702#discussion_r3601333745
X-GitHub-Login: ad-si
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/woxi/package.nix b/pkgs/by-name/wo/woxi/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  meta = {
> +    description = "Interpreter for a subset of the Wolfram Language";
> +    homepage = "https://github.com/ad-si/Woxi";
> +    changelog = "https://github.com/ad-si/Woxi/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.agpl3Plus;
> +    mainProgram = "woxi";
> +    maintainers = with lib.maintainers; [ ad-si ];
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;

No specific reason — changed to `lib.platforms.unix`.
