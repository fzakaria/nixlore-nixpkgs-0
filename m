From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] run0-sudo-shim: 1.3.1 -> 1.4.2
Date: Tue, 30 Jun 2026 20:51:22 +0000
Message-ID: <537139.c4847812324@nixpkgs.nixlore.dev>
In-Reply-To: <537139@nixpkgs.nixlore.dev>
References: <537139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537139#issuecomment-4847812324
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refactorings are because i played around with the thought of introducing other shims (such as for `doas`) as a multicall binary. Everything for that is in place and i am happy with the code structure now, but the changes needed to properly separate things into individual files produced quite long diffs
