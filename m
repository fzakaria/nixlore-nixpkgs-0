From: "71rd" <71rd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] schildi-revenge: Init at 2026.01.26
Date: Wed, 18 Feb 2026 03:32:46 +0000
Message-ID: <485350.c3918360568@nixpkgs.nixlore.dev>
In-Reply-To: <485350@nixpkgs.nixlore.dev>
References: <485350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485350#issuecomment-3918360568
X-GitHub-Login: 71rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased PR again to fix build failures when building ``schildi-revenge`` from commit c3c300c without a pre-cached `schildi-revenge.cargoDeps`.
These failures occured due to a bug in commit `93d623e` breaking the use of nix-fetchers when fetching builders and was fixed with #488336
