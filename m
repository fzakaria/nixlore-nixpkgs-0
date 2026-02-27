From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flac2mp3: init at 1.0.1
Date: Fri, 27 Feb 2026 19:24:11 +0000
Message-ID: <494902.rc2865846091@nixpkgs.nixlore.dev>
In-Reply-To: <494902.patch.81e08d58b388@nixpkgs.nixlore.dev>
References: <494902@nixpkgs.nixlore.dev> <494902.patch.81e08d58b388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494902#discussion_r2865846091
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flac2mp3/package.nix b/pkgs/by-name/fl/flac2mp3/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    tag = version;
> +    hash = "sha256-mzZAlCMQYcKEkeJ0464zE1+F5KwA9IjvAbx6aZVCaxI=";
> +  };
> +
> +  patches = [
> +    (fetchpatch {
> +      # Fix https://github.com/robinbowes/flac2mp3/issues/58
> +      url = "https://github.com/lfence/flac2mp3/commit/cf89d4abe09595299fcced61a42ed423a0186c20.patch";

Why this commit from a fork, rather than https://github.com/robinbowes/flac2mp3/pull/59?
