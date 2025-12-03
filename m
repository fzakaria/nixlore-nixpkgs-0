From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-linguist: use dependency nokogiri with patched libxml2
Date: Wed, 03 Dec 2025 08:14:10 +0000
Message-ID: <467322.rc2584067278@nixpkgs.nixlore.dev>
In-Reply-To: <467322@nixpkgs.nixlore.dev>
References: <467322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467322#discussion_r2584067278
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-linguist/Gemfile b/pkgs/by-name/gi/github-linguist/Gemfile
> @@ -0,0 +1,3 @@
> +source "https://rubygems.org"
> +
> +gem "github-linguist"

why this file is added to nixpkgs tree, are we need it?
