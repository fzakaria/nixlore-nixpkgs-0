From: "ferguscollins" <ferguscollins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rubywarrior: init at gem 0.2.0
Date: Tue, 26 May 2026 08:03:11 +0000
Message-ID: <524339.rc3302177186@nixpkgs.nixlore.dev>
In-Reply-To: <524339.patch.c44f42731387@nixpkgs.nixlore.dev>
References: <524339@nixpkgs.nixlore.dev> <524339.patch.c44f42731387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524339#discussion_r3302177186
X-GitHub-Login: ferguscollins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rubywarrior/Gemfile b/pkgs/by-name/ru/rubywarrior/Gemfile
> @@ -0,0 +1,5 @@
> +source "https://rubygems.org"
> +
> +gem "rubywarrior"
> +gem "base64"

`rubywarrior 0.2.0` was built for Ruby 3.3.0. In Ruby 3.4.0, `base64` was removed from the default set so it must now be included manually to avoid warnings from Bundler.
