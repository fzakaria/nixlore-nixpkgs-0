From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cyrus-sasl: fix Darwin build by setting `-std=gnu17`
Date: Sun, 19 Apr 2026 10:30:33 +0000
Message-ID: <511344.c4275712674@nixpkgs.nixlore.dev>
In-Reply-To: <511344@nixpkgs.nixlore.dev>
References: <511344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511344#issuecomment-4275712674
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This one is loads of rebuilds, so we probably need to do it on staging-next only for `isClang`, and then make it unconditional on staging after this merges.
