From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopanda2: init at 2.8.3
Date: Thu, 12 Nov 2026 19:41:14 +0000
Message-ID: <584203.rc4555443219@nixpkgs.nixlore.dev>
In-Reply-To: <584203.patch.f0bda73ac863@nixpkgs.nixlore.dev>
References: <584203@nixpkgs.nixlore.dev> <584203.patch.f0bda73ac863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584203#discussion_r4555443219
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gopanda2/package.nix b/pkgs/by-name/go/gopanda2/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +let
> +  pname = "gopanda2";
> +  version = "2.8.3";
> +
> +  src = fetchurl {
> +    url = "https://pandanet-igs.com/gopanda2/download/GoPanda2-${version}.AppImage";
> +    hash = "sha256-bnAiQwpruEopYn9JPYxnI/fAGI6xeu7H9ZBbOyMg6ug=";
> +  };

likewise, if you use `finalAttrs`, consider moving these into `wrapType2` to make consumers able to override easier.
