From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] haskellPackages: stackage LTS 24.36 -> LTS 24.38
Date: Thu, 30 Apr 2026 09:59:40 +0000
Message-ID: <510883.r4204194706@nixpkgs.nixlore.dev>
In-Reply-To: <510883@nixpkgs.nixlore.dev>
References: <510883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510883#pullrequestreview-4204194706
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looking at the release timeline again, staging branch-off will be on the 11th of May. This is less than two weeks out - I think we won't get another cycle in between now and then. Thus, I consider this PR the last one to reach 26.05.

Currently this branch looks in good shape. We only have `haskellPackages.ihp-migrate` failing, but I guess we can handle that on `staging` directly. We have #505221 anyway.

Reviewed-by: wolfgangwalther <wolfgangwalther@users.noreply.github.com>
