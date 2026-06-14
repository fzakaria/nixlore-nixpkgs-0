From: "MangoIV" <MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 24.38 -> Nightly 2026-09-13; ghc: 9.10.3 -> 9.12.5-rc3
Date: Sun, 14 Jun 2026 13:11:18 +0000
Message-ID: <521260.c4701850674@nixpkgs.nixlore.dev>
In-Reply-To: <521260@nixpkgs.nixlore.dev>
References: <521260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521260#issuecomment-4701850674
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann what is „stuff“? Anything else except cabal-install? Maybe we can apply the patch that makes cabal-install compatible with semaphore compat to our branch instead? The compiler will only support v2 from 9.12.5 on. 
So it may be good to do that anyway since only like that semaphore-compat will keep working. 

I’m unsure about the timeline for cabal-install 3.18 which will ship that patch anyway.
