From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] rocmPackages: 7.2.3 -> 10.1.0
Date: Wed, 14 Oct 2026 18:59:27 +0000
Message-ID: <573885.c6176009918@nixpkgs.nixlore.dev>
In-Reply-To: <573885@nixpkgs.nixlore.dev>
References: <573885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573885#issuecomment-6176009918
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given the scope and incidence of mistakes I'd suggest moving this to multiple separate PRs.

introduce rocmPackages_10 (avoids needing something like a long running branch to host the changes)
init llvm
init the reset of rocmPackages
separate PR's for comparability fixes to other packages 
breaking change pr to switch rocmPackages from 7 -> 10

Possible sub prs for more complex package changes:
- composable_kernel changes
- rocblas changes
- hipblaslt changes
- tensile needs some closer attention as it's home change bleeds into other packages
- rocmlir/rocmlirtriton packaging
