From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mdbook-rss-feed: tell the difference with the full package
Date: Tue, 18 Aug 2026 13:23:00 +0000
Message-ID: <553380.rc3804433342@nixpkgs.nixlore.dev>
In-Reply-To: <553380.rc3799553174@nixpkgs.nixlore.dev>
References: <553380@nixpkgs.nixlore.dev> <553380.rc3799553174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553380#discussion_r3804433342
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdbook-rss-feed-full/package.nix b/pkgs/by-name/md/mdbook-rss-feed-full/package.nix
> @@ -0,0 +1,9 @@
> +{
> +  mdbook-rss-feed,
> +  ...

Interesting... I'm not sure how this should go, but I don't think this needs to block this PR.
