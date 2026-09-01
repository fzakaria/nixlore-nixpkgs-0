From: "BerriJ" <BerriJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Change networking.firewall.checkReversePath to "loose"
Date: Tue, 01 Sep 2026 12:01:17 +0000
Message-ID: <550306.c5493608136@nixpkgs.nixlore.dev>
In-Reply-To: <550306@nixpkgs.nixlore.dev>
References: <550306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550306#issuecomment-5493608136
X-GitHub-Login: BerriJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have created a PR https://github.com/NixOS/nixpkgs/pull/558149 which fixes the nftables test race condition. As I have thought, the test failure that you observed is unrelated to this PR and also happens in hydra from time to time.
