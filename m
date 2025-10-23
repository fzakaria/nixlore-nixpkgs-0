From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniflux: 2.2.13 -> 2.2.14
Date: Thu, 23 Oct 2025 22:06:54 +0000
Message-ID: <454793.rc2457568908@nixpkgs.nixlore.dev>
In-Reply-To: <454793.rc2456848765@nixpkgs.nixlore.dev>
References: <454793@nixpkgs.nixlore.dev> <454793.rc2456848765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454793#discussion_r2457568908
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/miniflux.nix b/nixos/modules/services/web-apps/miniflux.nix

Wait no, you forgot to remove "and make sure to create the hstore extension in it" from the option description. Remove that, please. Looks like the change suggestion did not render the way I expected it to.

At which point you are amending your commit anyway, so please make your commit message include the link to the release notes I was referring to in <https://github.com/NixOS/nixpkgs/pull/454793#pullrequestreview-3372962226>.
