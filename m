From: "aaravrav" <aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.kate: split KWrite into a separate output
Date: Fri, 17 Jul 2026 18:16:22 +0000
Message-ID: <543007.c5006193737@nixpkgs.nixlore.dev>
In-Reply-To: <543007@nixpkgs.nixlore.dev>
References: <543007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543007#issuecomment-5006193737
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The maintainability objection to that PR was that it patched generated files that get overwritten on the next KDE gear bump. Here, it is is a hand written derivation and the split is a proper additional output so that does not apply
