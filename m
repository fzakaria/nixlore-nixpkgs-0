From: "stackcoder" <stackcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: Restore use of NixOS-provided exiftool
Date: Sun, 21 Jun 2026 22:20:03 +0000
Message-ID: <533313.rc3449145426@nixpkgs.nixlore.dev>
In-Reply-To: <533313.rc3443596700@nixpkgs.nixlore.dev>
References: <533313@nixpkgs.nixlore.dev> <533313.rc3443596700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533313#discussion_r3449145426
X-GitHub-Login: stackcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
> @@ -203,6 +200,11 @@ stdenv.mkDerivation (finalAttrs: {
>  
>      echo '${builtins.toJSON buildLock}' > "$packageOut/build/build-lock.json"
>  
> +    # If exiftool-vendored.pl isn't found, exiftool is searched for on the PATH

fixed.
