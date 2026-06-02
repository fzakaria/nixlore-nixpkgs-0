From: "corps-fini" <corps-fini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ut2004: init at OldUnreal patch 3374-preview-23
Date: Tue, 02 Jun 2026 14:52:37 +0000
Message-ID: <519077.rc3342160043@nixpkgs.nixlore.dev>
In-Reply-To: <519077.rc3326093516@nixpkgs.nixlore.dev>
References: <519077@nixpkgs.nixlore.dev> <519077.rc3326093516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519077#discussion_r3342160043
X-GitHub-Login: corps-fini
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

`copyDesktopItems` is not necessary in the script indeed but necessary in `nativeBuildInputs`.
