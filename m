From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] haskellPackages: stackage LTS 24.26 -> LTS 24.27
Date: Tue, 20 Jan 2026 01:24:46 +0000
Message-ID: <478767.c3770629374@nixpkgs.nixlore.dev>
In-Reply-To: <478767@nixpkgs.nixlore.dev>
References: <478767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478767#issuecomment-3770629374
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Eval/compare failure is due to the same issue as https://github.com/NixOS/nixpkgs/pull/481734#issuecomment-3770116207. It will stick around until all merge conflicts are resolved. Once a commit resolving the conflicts is pushed to haskell-updates, the job should succeed without further changes.
