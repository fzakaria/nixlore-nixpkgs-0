From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Modelio: init at 5.4.1
Date: Wed, 10 Jun 2026 14:07:37 +0000
Message-ID: <508042.c4671113611@nixpkgs.nixlore.dev>
In-Reply-To: <508042@nixpkgs.nixlore.dev>
References: <508042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508042#issuecomment-4671113611
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wait for the next release version of the program as some changes for nixos got merged

Depending on how often they release and how big the changes are, you may be able to justify pulling in those changes with `fetchpatch` without waiting for a release.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#fetching-patches
