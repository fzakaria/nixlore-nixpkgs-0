From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kani: init at 0.67.0
Date: Fri, 28 Nov 2025 22:47:12 +0000
Message-ID: <465718.rc2572627480@nixpkgs.nixlore.dev>
In-Reply-To: <465718.patch.c329ef2ad665@nixpkgs.nixlore.dev>
References: <465718@nixpkgs.nixlore.dev> <465718.patch.c329ef2ad665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465718#discussion_r2572627480
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kani/package.nix b/pkgs/by-name/ka/kani/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  cargoHash = "sha256-HNkdsJh45YNujEsbwOB5ZBv7YH2d2eWRyUwhSAS+LNQ=";
> +
> +  patches = [
> +    (fetchpatch2 {
> +      name = "kani-stub-ld.patch";
> +      url = "https://github.com/model-checking/kani/commit/76a4adc4de498b16b9ad3cf9ae77e53ed9c54c7a.patch";
> +      hash = "sha256-hTkzfjlEWNEd0FshaR9+EVUEdblTk/weV0Ij7E/H9dQ=";
> +    })

Patches should have a comment explaining what they're for, if possible
