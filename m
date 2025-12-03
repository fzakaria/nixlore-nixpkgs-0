From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-linguist: use dependency nokogiri with patched libxml2
Date: Wed, 03 Dec 2025 22:38:56 +0000
Message-ID: <467322.rc2586837856@nixpkgs.nixlore.dev>
In-Reply-To: <467322.rc2584067278@nixpkgs.nixlore.dev>
References: <467322@nixpkgs.nixlore.dev> <467322.rc2584067278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467322#discussion_r2586837856
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-linguist/Gemfile b/pkgs/by-name/gi/github-linguist/Gemfile
> @@ -0,0 +1,3 @@
> +source "https://rubygems.org"
> +
> +gem "github-linguist"

It is supposed to be used with bundlerApp (https://nixos.org/manual/nixpkgs/unstable/#packaging-applications), and it is needed for generating the lockfile.
