From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vllm: 0.16.0 -> 0.24.0
Date: Tue, 04 Aug 2026 13:58:10 +0000
Message-ID: <498040.c5180097068@nixpkgs.nixlore.dev>
In-Reply-To: <498040@nixpkgs.nixlore.dev>
References: <498040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498040#issuecomment-5180097068
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should I split [model-hosting-container-standards: 0.1.14 -> 0.1.16](https://github.com/NixOS/nixpkgs/pull/498040/commits/f64ae4299bf15fcff7f770f03b41c030f2a48546) and [aiter: fix composable kernel link](https://github.com/NixOS/nixpkgs/pull/498040/commits/02a9480806ef125de52e42c985270a830689f865) into different PRs, or we can leave here, given that those fixes only affect vllm at the moment, and to incentive vllm to be merged sooner? :D

Both packages are broken on master currently, model-hosting-container standards does not build at 0.1.14, and on 0.1.16 it fails at runtime presently due to fastapi/starlette version incompatibility (the patch is submitted upstream), and aiter is unable to build any kernel because composable_kernel is now a part of monorepo
