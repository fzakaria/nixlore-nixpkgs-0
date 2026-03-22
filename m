From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vllm: 0.16.0 -> 0.24.0
Date: Sun, 22 Mar 2026 15:23:36 +0000
Message-ID: <498040.c4106448166@nixpkgs.nixlore.dev>
In-Reply-To: <498040@nixpkgs.nixlore.dev>
References: <498040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498040#issuecomment-4106448166
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @CertainLach: I made a PR in your fork; [CertainLach#2](https://github.com/CertainLach/nixpkgs/pull/2) - as I did a mild cleanup by pulling out quack (had it in vllm before) etc, so I will let it compile again "over night", but I don't expect it to have actually changed.
> > Edit: Still works fine after rebuild.
> 
> Thanks for the help. I think that the non-vllm changes can be submitted in separate PRs to nixpkgs directly.

Even if the package has no other purpose? With that amount of dependencies Im a bit worried it might take weeks to merge individual PRs, we might need quite a bit of support from maintainers with commit bits for this.
