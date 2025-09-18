From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uradvd: 0-unstable-2025-08-16 -> r26-1e64364d
Date: Thu, 18 Sep 2025 00:00:32 +0000
Message-ID: <443901.c3304895563@nixpkgs.nixlore.dev>
In-Reply-To: <443901@nixpkgs.nixlore.dev>
References: <443901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443901#issuecomment-3304895563
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nevermind, tested it locally using `nix-build --attr pkgs.uradvd.passthru.tests` which worked.
Also I altered the version to something wrong, reran the test and verified it then failed.
