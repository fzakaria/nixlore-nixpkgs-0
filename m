From: "BerriJ" <BerriJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nordvpn: make more secure and robust
Date: Sun, 06 Sep 2026 18:12:44 +0000
Message-ID: <547437.rc3944833928@nixpkgs.nixlore.dev>
In-Reply-To: <547437.patch.c1fd43f10723@nixpkgs.nixlore.dev>
References: <547437@nixpkgs.nixlore.dev> <547437.patch.c1fd43f10723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547437#discussion_r3944833928
X-GitHub-Login: BerriJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nordvpn.md b/nixos/modules/services/networking/nordvpn.md

We can remove line 16 now since `networking.firewall.checkReversePath` now defaults to `loose` (see https://github.com/NixOS/nixpkgs/pull/550306) . This also means that the comment below (L20) can also be removed.
