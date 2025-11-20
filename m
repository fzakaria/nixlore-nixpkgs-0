From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mew: init at 1.0-unstable-2025-06-20
Date: Thu, 20 Nov 2025 04:31:46 +0000
Message-ID: <463370.rc2544294464@nixpkgs.nixlore.dev>
In-Reply-To: <463370.patch.935631dc4dc6@nixpkgs.nixlore.dev>
References: <463370@nixpkgs.nixlore.dev> <463370.patch.935631dc4dc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463370#discussion_r2544294464
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mew/package.nix b/pkgs/by-name/me/mew/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  pname = "mew";
> +  version = "1.0-unstable-2025-06-20";
> +  src = builtins.fetchGit {
> +    url = "https://codeberg.org/sewn/mew.git";
> +    rev = "af6440da8fe6683cf0b873e0a98c293bf02c3447";
> +  };
> +  buildInputs = [
> +    pkg-config

Move `pkg-config` (& any other tools executing on the build host) to `nativeBuildInputs`.
