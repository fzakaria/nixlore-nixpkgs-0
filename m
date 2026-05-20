From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidromePlugins.audiomuseai: init at 8
Date: Wed, 20 May 2026 17:21:19 +0000
Message-ID: <522214.rc3275825933@nixpkgs.nixlore.dev>
In-Reply-To: <522214.patch.fe2e008b8812@nixpkgs.nixlore.dev>
References: <522214@nixpkgs.nixlore.dev> <522214.patch.fe2e008b8812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522214#discussion_r3275825933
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

> (I did not add myself to maintainers because the other plugins also had no maintainer set hence I assumed it is not needed in this case)

To ensure that plugins were owned [I inherited the meta.maintainers from the navidrome package](https://github.com/OriCat101/nixpkgs/blob/fe2e008b8812c1bfa935b3ead94b2a6dee3b01b4/pkgs/by-name/na/navidrome/plugins/build-plugin.nix#L58-L61).

I set it up so that you could set the meta.maintainers to take ownership of a plugin.

I'm not requesting/requiring that you do so, that's up to your desire/capacity/etc, I just want to let you know that you have the option.
