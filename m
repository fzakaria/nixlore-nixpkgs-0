From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dwm: init module
Date: Thu, 22 Jan 2026 07:08:18 +0000
Message-ID: <470575.rc2715595451@nixpkgs.nixlore.dev>
In-Reply-To: <470575.patch.4666c5d124df@nixpkgs.nixlore.dev>
References: <470575@nixpkgs.nixlore.dev> <470575.patch.4666c5d124df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470575#discussion_r2715595451
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix

The commit itself is fine, but the order needs to be swapped - checking out to d507c3dfcd832fbe7b4f1f612f09cc4ad4708ed6 would fail to eval since the maintainer entry doesn't exist at that point
