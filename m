From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rubyPackages: update, pin rails
Date: Wed, 17 Sep 2025 20:29:18 +0000
Message-ID: <443679.rc2356698094@nixpkgs.nixlore.dev>
In-Reply-To: <443679.rc2355261778@nixpkgs.nixlore.dev>
References: <443679@nixpkgs.nixlore.dev> <443679.rc2355261778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443679#discussion_r2356698094
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ruby-packages.nix b/pkgs/top-level/ruby-packages.nix
> @@ -669,17 +796,6 @@
> [...]
> -    platforms = [ ];
> -    source = {
> -      remotes = [ "https://rubygems.org" ];
> -      sha256 = "1pmjm87p0hxnknp33cxyvkgbr1swfp9gcznssmalm9z8kwyancb9";
> -      type = "gem";
> -    };
> -    version = "0.17.13";
> -  };

not in Gemfile
