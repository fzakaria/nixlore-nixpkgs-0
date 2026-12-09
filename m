From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/geoclue: GeoIP lookup fails due to missing ip lookup method
Date: Wed, 09 Dec 2026 11:11:11 +0000
Message-ID: <598099.c7549085463@nixpkgs.nixlore.dev>
In-Reply-To: <598099@nixpkgs.nixlore.dev>
References: <598099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598099#issuecomment-7549085463
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this a dupe of #68489? Specifically, does [this workaround](https://github.com/NixOS/nixpkgs/issues/68489#issuecomment-3200047267) work for you? If so, it might be time to remove `services.geoclue2.enableDemoAgent = false;` from `nixos/modules/services/desktop-managers/gnome.nix`.
