From: "Ai-Ya-Ya" <Ai-Ya-Ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.dataframe: pin to 0.3.3.6
Date: Fri, 23 Jan 2026 20:15:21 +0000
Message-ID: <479504.c3792201569@nixpkgs.nixlore.dev>
In-Reply-To: <479504@nixpkgs.nixlore.dev>
References: <479504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479504#issuecomment-3792201569
X-GitHub-Login: Ai-Ya-Ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other changes: 

- `ihaskell-dataframe`: jailbroke `random >= 1.3`
- `dataframe-persistent`: jailbroke and ignored checks, which depend on `dataframe >= 0.4`
  - Perhaps this counts as breaking library coherence but I thought this would be easier than making a `df-persistent` version pinned to `df-0.3.3.6`
- `linux-ptrace`: rebroke; not sure why it was marked unbroken by a transitive regen but the dependencies on `base` correspond to GHC 7
