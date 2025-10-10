From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hackrf, soapyhackrf: fix build for cmake 4
Date: Fri, 10 Oct 2025 07:38:50 +0000
Message-ID: <450306.c3388672231@nixpkgs.nixlore.dev>
In-Reply-To: <450306@nixpkgs.nixlore.dev>
References: <450306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450306#issuecomment-3388672231
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. I've removed the unneeded cmake flag from hackrf
2. In the meanwhile, upstream (all soapy sdr driver libs to be precise) have bumped the cmake version by themselves, so I switched to backporting the upstream commit instead of the one from my PR. Gonna do so for all of my other soapy* PRs in Nixpkgs too.
