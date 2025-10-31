From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] idris2: 0.7.0 -> 0.8.0, idris2Packages.idris2Lsp: 2024-01-21 -> 2025-09-10
Date: Fri, 31 Oct 2025 21:55:16 +0000
Message-ID: <457345.c3475005348@nixpkgs.nixlore.dev>
In-Reply-To: <457345@nixpkgs.nixlore.dev>
References: <457345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457345#issuecomment-3475005348
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For one thing the test expectations needed to be updated. I didn't spend the time to make that fully resilient to the next update (the expectation still hard codes the binary TTC version), but I removed the hard coded compiler version at least.
