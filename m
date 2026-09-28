From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] various: add meta.identifier.cpeParts to a batch of packages
Date: Mon, 28 Sep 2026 12:30:23 +0000
Message-ID: <567827.r5338575071@nixpkgs.nixlore.dev>
In-Reply-To: <567827@nixpkgs.nixlore.dev>
References: <567827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567827#pullrequestreview-5338575071
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

the vendors you listed seem incorrect.
E.g. for a2ps, [https://nvd.nist.gov/products/cpe/search/results?keyword=cpe:2.3:a:gnu:a2ps:\*:\*:\*:\*:\*:\*:\*:\*](https://nvd.nist.gov/products/cpe/search/results?keyword=cpe:2.3:a:gnu:a2ps:*:*:*:*:*:*:*:*) lists CVEs, but `a2ps:a2ps` (as you declared here) does not. Repology does also show vendor information.
