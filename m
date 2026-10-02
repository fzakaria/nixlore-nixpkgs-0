From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-sans-flex: init
Date: Fri, 02 Oct 2026 09:09:38 +0000
Message-ID: <471699.rc4164342292@nixpkgs.nixlore.dev>
In-Reply-To: <471699.patch.785e4df1e01d@nixpkgs.nixlore.dev>
References: <471699@nixpkgs.nixlore.dev> <471699.patch.785e4df1e01d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471699#discussion_r4164342292
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/google-sans-flex/package.nix b/pkgs/by-name/go/google-sans-flex/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  version = "1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "he1zu";
> +    repo = "google-sans-flex";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-r0OpOnxuYnC0ttYuzuFDobfpnkSb0dlFqvFrqKXdHTM=";
> +  };

Cant we download from [this repo](https://github.com/googlefonts/googlesans-flex)? If no then how about the Google API?
