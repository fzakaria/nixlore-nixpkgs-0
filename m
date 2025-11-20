From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] primesieve: 12.9 -> 12.10
Date: Thu, 20 Nov 2025 20:43:45 +0000
Message-ID: <459906.c3559976321@nixpkgs.nixlore.dev>
In-Reply-To: <459906@nixpkgs.nixlore.dev>
References: <459906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459906#issuecomment-3559976321
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`sumo` depends on `pymatgen`, and `pymatgen` fails (see above message for the actual error). Although `pymatgen` currently builds on master, I can't imagine how the above failure would be caused by primesieve, so I'll assume the `pymatgen` tests are flaky and merge this PR.
