From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 24.34 -> LTS 24.36
Date: Fri, 10 Apr 2026 09:37:56 +0000
Message-ID: <504509.c4222586680@nixpkgs.nixlore.dev>
In-Reply-To: <504509@nixpkgs.nixlore.dev>
References: <504509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504509#issuecomment-4222586680
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our builds for haskell-updates are queued behind current staging-next - which we missed by a few days anyway. Thus, we're not in a hurry. I decided to merge #508558, which is another bump to LTS 24.36. It doesn't have many rebuilds, so I ran nixpkgs-review on them - no failures for maintained packages introduced that way. Will trigger another hydra evaluation and once that's done (probably in a few days), we can mark broken and merge.
