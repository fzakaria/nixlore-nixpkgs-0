From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Proton VPN: update Linux and Darwin packages
Date: Thu, 19 Nov 2026 14:59:53 +0000
Message-ID: <551532.rc4630545124@nixpkgs.nixlore.dev>
In-Reply-To: <551532.rc4621860087@nixpkgs.nixlore.dev>
References: <551532@nixpkgs.nixlore.dev> <551532.rc4621860087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551532#discussion_r4630545124
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/proton-vpn-api-core/default.nix b/pkgs/development/python-modules/proton-vpn-api-core/default.nix

Little update regarding this, according to them on the issue they seem to be moving Protun to be on the public Proton regsitry of their Rust crates, and then they will remove the submodule and we should just be able to get it from there after the next public release of Protun. So we will have to wait until next release to remove the hacky stuff.
