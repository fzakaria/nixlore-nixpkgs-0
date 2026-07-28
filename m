From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: avoid massive chain of optionalAttrs
Date: Tue, 28 Jul 2026 11:13:14 +0000
Message-ID: <542082.c5103399092@nixpkgs.nixlore.dev>
In-Reply-To: <542082@nixpkgs.nixlore.dev>
References: <542082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542082#issuecomment-5103399092
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think stuff that defaults to empty strings and doesn't change behavior that way can probably just be `inherit`ed unconditionally (maybe in a separate change via staging).
