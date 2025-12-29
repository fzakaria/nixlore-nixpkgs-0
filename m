From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] weblate: 5.14.3 -> 5.15.1, python3Packages.translate-toolkit: 3.16.1 -> 3.17.5, python3Packages.(unicode-segmentation-rs|pyaskalono): init
Date: Mon, 29 Dec 2025 22:19:24 +0000
Message-ID: <474309.rc2651866581@nixpkgs.nixlore.dev>
In-Reply-To: <474309.patch.9041a48e8b65@nixpkgs.nixlore.dev>
References: <474309@nixpkgs.nixlore.dev> <474309.patch.9041a48e8b65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474309#discussion_r2651866581
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/weblate/package.nix b/pkgs/by-name/we/weblate/package.nix

Sorry, I keep finding stuff. standardwebhooks was removed as a dependency and is only used for unit tests, which we don't run currently.
