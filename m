From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openomf: fix build with cmake 4
Date: Wed, 08 Oct 2025 13:43:54 +0000
Message-ID: <449697.c3381619034@nixpkgs.nixlore.dev>
In-Reply-To: <449697@nixpkgs.nixlore.dev>
References: <449697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449697#issuecomment-3381619034
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails due to argtable needing fixed as well: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/ar/argtable/package.nix

Edit: Should build with https://github.com/NixOS/nixpkgs/pull/450094 merged
