From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: establish initial automation/AI/LLM policy
Date: Wed, 29 Apr 2026 20:43:25 +0000
Message-ID: <514587.c4347379553@nixpkgs.nixlore.dev>
In-Reply-To: <514587@nixpkgs.nixlore.dev>
References: <514587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514587#issuecomment-4347379553
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I think it would be good to also add a [`AGENTS.md`](https://agents.md) inside of the Nixpkgs repository after this pr that lists the do and don't so if someone comes up in claude-code and it should specify this policy automatically.
> 
> The whole idea of this change is to enforce keeping humans in the loop. Adding dedicated hands off LLM hooks seems like a step in the wrong direction. We want humans to follow the rules explicitly.

Some projects have an AGENTS.md telling the agent to tell the operator to read the contribution policy, see https://github.com/ggml-org/llama.cpp/blob/master/AGENTS.md — we could do the same. In our case, it could be that LLM power users would be expected to replace this *after* reading the contribution policy with something that would make the harness comply with the contribution guidelines, and anyone who ignores the warning and proceeds would consciously violate the policy, and therefore their "contributions" should be taken with a grain of salt (if not rejected outright for being "extractive" in the sense LLVM guidebook uses this word).
