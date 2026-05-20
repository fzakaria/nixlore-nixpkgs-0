From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidromePlugins.audiomuseai: init at 8
Date: Wed, 20 May 2026 18:39:59 +0000
Message-ID: <522214.rc3276326514@nixpkgs.nixlore.dev>
In-Reply-To: <522214.rc3275825933@nixpkgs.nixlore.dev>
References: <522214@nixpkgs.nixlore.dev> <522214.rc3275825933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522214#discussion_r3276326514
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/navidrome/plugins/audiomuseai/package.nix b/pkgs/by-name/na/navidrome/plugins/audiomuseai/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo = "AudioMuse-AI-NV-plugin";
> +    tag = "v${version}";
> +    hash = "sha256-WyobjyadD9IcY6mFYhCmuQgLbnoHpDoiLfINNfKmQM8=";
> +  };
> +
> +  vendorHash = "sha256-mXes+doBSa5kcfHp1cuzTz30wnyyPN7NLC0iOSL8FDo=";
> +
> +  meta = {

all good wanted to extend the option. Will be happy to review any future PRs if/when you make them.
