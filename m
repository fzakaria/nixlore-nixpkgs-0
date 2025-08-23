From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nmgui: init at 1.0.0
Date: Sat, 23 Aug 2025 14:55:27 +0000
Message-ID: <436160.rc2296121834@nixpkgs.nixlore.dev>
In-Reply-To: <436160.patch.b65a6037444f@nixpkgs.nixlore.dev>
References: <436160@nixpkgs.nixlore.dev> <436160.patch.b65a6037444f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436160#discussion_r2296121834
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nm/nmgui/package.nix b/pkgs/by-name/nm/nmgui/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +    version = "1.5.1";
> +
> +    src = fetchFromGitHub {
> +      owner = "s-adi-dev";
> +      repo = "nmcli";
> +      rev = "73cc4bd1eae853ca0bffbdd2b14617d01f636b1d";
> +      hash = "sha256-F97jovck2T5BzbQLdNXBlB1HDbYC3Rdd90NMDXY2lFE=";
> +    };

Why use the fork? There are no meaningful-to-Nixpkgs changes since 1.5.0, and this isn't the "official" Python nmcli anyway

https://github.com/ushiboy/nmcli/compare/v1.5.0...73cc4bd1eae853ca0bffbdd2b14617d01f636b1d
