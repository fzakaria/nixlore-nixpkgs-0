From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ut2004: init at OldUnreal patch 3374-preview-23
Date: Fri, 29 May 2026 20:28:36 +0000
Message-ID: <519077.rc3326758491@nixpkgs.nixlore.dev>
In-Reply-To: <519077.rc3326093516@nixpkgs.nixlore.dev>
References: <519077@nixpkgs.nixlore.dev> <519077.rc3326093516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519077#discussion_r3326758491
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/ut2004/package.nix b/pkgs/by-name/ut/ut2004/package.nix
> @@ -0,0 +1,177 @@
> [...]
> +    # Install game data.
> +    mkdir -p "$out"/opt
> +    mv ut2004 "$out"/opt
> +
> +    # Install icons.
> +    mkdir -p "$out"/share
> +    mv icons "$out"/share
> +    copyDesktopItems

I believe this derivation will require substantial changes, similar to https://github.com/NixOS/nixpkgs/pull/525481/changes#diff-e2dcf03b5eaad566d8efe5870b459062a4727b29b1dab3524bcb11afee2072ba to be able to be played on darwin. I would like to propose that the platform "aarch64-darwin" is removed until these changes are implemented.

II would be delighted to help this implementation in this pull request, but I believe making this a second one after getting linux merged first will be the easier route.
