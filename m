From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vllm: 0.16.0 -> 0.24.0
Date: Tue, 04 Aug 2026 14:08:29 +0000
Message-ID: <498040.c5180221887@nixpkgs.nixlore.dev>
In-Reply-To: <498040@nixpkgs.nixlore.dev>
References: <498040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498040#issuecomment-5180221887
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> as stated above, this PR does not compile for me for the two issues above. CUDA build

The problem is, this package breaks constantly due to dependency changes, needs to be constantly rebased, and those rebases cause more breakages

It would be much better if it was finally merged to master so vllm breakages would be visible to the authors that propose breaking changes to the dependencies

I will try to fix the most obvious breakages, but I think at this point it would be just easier to wait for some fixes after the merge
