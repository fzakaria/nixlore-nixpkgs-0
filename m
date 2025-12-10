From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-linguist: use dependency nokogiri with patched libxml2
Date: Wed, 10 Dec 2025 12:29:06 +0000
Message-ID: <467322.rc2606479268@nixpkgs.nixlore.dev>
In-Reply-To: <467322.rc2584067278@nixpkgs.nixlore.dev>
References: <467322@nixpkgs.nixlore.dev> <467322.rc2584067278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467322#discussion_r2606479268
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-linguist/Gemfile b/pkgs/by-name/gi/github-linguist/Gemfile
> @@ -0,0 +1,3 @@
> +source "https://rubygems.org"
> +
> +gem "github-linguist"

Does we really use the in-nixpkgs-tree file? We have spesific the Gemfile in the src

https://github.com/mdaniels5757/nixpkgs/blob/8e0c975c7c6381aef5b4bcaa199f328e3044469e/pkgs/by-name/gi/github-linguist/package.nix#L21
