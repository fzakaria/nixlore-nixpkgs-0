From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rubyPackages: update, pin rails
Date: Wed, 17 Sep 2025 20:29:34 +0000
Message-ID: <443679.rc2356698536@nixpkgs.nixlore.dev>
In-Reply-To: <443679.rc2355262230@nixpkgs.nixlore.dev>
References: <443679@nixpkgs.nixlore.dev> <443679.rc2355262230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443679#discussion_r2356698536
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ruby-packages.nix b/pkgs/top-level/ruby-packages.nix
> @@ -824,34 +950,15 @@
> [...]
> -    source = {
> -      remotes = [ "https://rubygems.org" ];
> -      sha256 = "0b3p0mjz6l4dya5k8z0nsq186r1yvkbkrwaqgrg23lr96l24r381";
> -      type = "gem";
> -    };
> -    version = "8.2.5";
> -  };
> -  dnsruby = {

not in Gemfile
