From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.streamly-core: Fix cross-compilation
Date: Fri, 26 Dec 2025 17:55:02 +0000
Message-ID: <473393.c3693171264@nixpkgs.nixlore.dev>
In-Reply-To: <473393@nixpkgs.nixlore.dev>
References: <473393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473393#issuecomment-3693171264
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> build got stuck on `haskellPackages.streamly-core`. Gave it 2h, but GHC was stuck at 100% usage without any new output. Upstream ticket [composewell/streamly#2840](https://github.com/composewell/streamly/issues/2840) details this issue.
> 
> Patch out the pragma that makes the compilation hang.

I can confirm the hang and the fix by this PR. LGTM.
