From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tokendiff: init at v0.1.1
Date: Fri, 06 Feb 2026 16:11:48 +0000
Message-ID: <486627.r3763920472@nixpkgs.nixlore.dev>
In-Reply-To: <486627@nixpkgs.nixlore.dev>
References: <486627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486627#pullrequestreview-3763920472
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

With one star and no activity for 2 months after the initial batch of commits, I'm not sure this should be added to nixpkgs:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package
> Is the package ready for general use? We don't want to include projects that are too immature or are going to be abandoned immediately. In case of doubt, check with upstream.

> How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small.

> Is the software actively maintained upstream?

Not closing this PR outright, but forking the project to add a `default.nix`/`flake.nix` would probably be a better idea than this.
