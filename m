From: "aaravrav" <aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc4: init at 3.0.24-unstable-2026-10-07
Date: Thu, 08 Oct 2026 06:33:28 +0000
Message-ID: <558714.rc4215669947@nixpkgs.nixlore.dev>
In-Reply-To: <558714.rc4210333864@nixpkgs.nixlore.dev>
References: <558714@nixpkgs.nixlore.dev> <558714.rc4210333864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558714#discussion_r4215669947
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vl/vlc4/package.nix b/pkgs/by-name/vl/vlc4/package.nix
> @@ -0,0 +1,557 @@
> [...]
> +      set -eu -o pipefail
> +      nixpkgs=$(git rev-parse --show-toplevel)
> +      package="$nixpkgs/pkgs/by-name/vl/vlc4/package.nix"
> +      ${lib.getExe nix-update} "$UPDATE_NIX_ATTR_PATH" \
> +        --file "$nixpkgs" \
> +        --override-filename "$package" \
> +        --version=branch
> +    '';

forgot to remove that after testing, also the added --test flag
