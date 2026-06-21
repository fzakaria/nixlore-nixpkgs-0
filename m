From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mariadb: mark insecure
Date: Sun, 21 Jun 2026 18:41:28 +0000
Message-ID: <533963.r4540118615@nixpkgs.nixlore.dev>
In-Reply-To: <533963@nixpkgs.nixlore.dev>
References: <533963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533963#pullrequestreview-4540118615
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also forces the KDE PIM module to throw an error which is per default enabled for KDE Plasma and fails nixosTests.plasma6. I am not sure how to best proceed here. So this definitely blocks the channel in multiple ways and cannot be merged as is.

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/kde-pim.nix

cc @k900
