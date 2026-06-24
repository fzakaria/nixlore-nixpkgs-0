From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] config: make `allowBroken` actully allow everything marked as broken
Date: Wed, 24 Jun 2026 16:05:40 +0000
Message-ID: <534854.c4791291001@nixpkgs.nixlore.dev>
In-Reply-To: <534854@nixpkgs.nixlore.dev>
References: <534854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534854#issuecomment-4791291001
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Im currently not seeing how it would be possible to migrate `allowBrokenPredicate` to the current problems options with out rewriting it a bit to make it possible to handle predicates as matchers.
