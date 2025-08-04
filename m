From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix_2_3: drop and raise minver to 2.18
Date: Mon, 04 Aug 2025 19:09:05 +0000
Message-ID: <428076.c3152025129@nixpkgs.nixlore.dev>
In-Reply-To: <428076@nixpkgs.nixlore.dev>
References: <428076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428076#issuecomment-3152025129
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here some traffic statistics from cache.nixos.org to drive the decision:

Ah, nice, thank you!

Nix 2.3 at 0.58% is used less than 9 other Nix versions, all of which have already been removed from Nixpkgs: 2.13, 2.15, 2.17, 2.18, 2.19, 2.20, 2.22, 2.23 and 2.26. Given that all of these must be on older releases of Nixpkgs, where these versions are still available, we can assume that a fair share of this 0.58% is *also* on older Nixpkgs revisions, so not affected by the removal. The number of users with (Nix 2.3, Nixpkgs unstable 25.11) should be really small...
