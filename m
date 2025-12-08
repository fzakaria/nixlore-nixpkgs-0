From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 24.21 -> LTS 24.23
Date: Mon, 08 Dec 2025 14:29:44 +0000
Message-ID: <466258.c3627204478@nixpkgs.nixlore.dev>
In-Reply-To: <466258@nixpkgs.nixlore.dev>
References: <466258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466258#issuecomment-3627204478
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Handing over to @sternenseemann today. Current status:
- This PR is essentially still new, I just merged https://github.com/NixOS/nixpkgs/pull/467575, but LTS 24.23 was released yesterday, so maybe update to that first before triggering another hydra evaluation.
- I merged big parts of https://github.com/NixOS/nixpkgs/pull/445672 and we should merge something similar to https://github.com/NixOS/nixpkgs/pull/467571 soon. We can then iterate more on the iserv-proxy stuff to make it work in more cases, test more of the package set with it etc.
