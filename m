From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: avoid massive chain of optionalAttrs
Date: Tue, 28 Jul 2026 11:08:43 +0000
Message-ID: <542082.c5103340196@nixpkgs.nixlore.dev>
In-Reply-To: <542082@nixpkgs.nixlore.dev>
References: <542082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542082#issuecomment-5103340196
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this translate to a measurable difference in evaluation speed though? I've usually struggled to measure a significant difference since haskellPackages is so bottlenecked on the parser.

This change does imo hurt readability, so I'm interested to learn whether it's worth it.
