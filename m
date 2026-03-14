From: "Coda-Coda" <Coda-Coda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildLakePackage, leanPackages: init
Date: Sat, 14 Mar 2026 04:02:23 +0000
Message-ID: <497946.c4059413707@nixpkgs.nixlore.dev>
In-Reply-To: <497946@nixpkgs.nixlore.dev>
References: <497946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497946#issuecomment-4059413707
X-GitHub-Login: Coda-Coda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've read through the proposed changes and it all looks reasonable to me. Thanks again for the effort you've put in! A couple of thoughts/questions:

I haven't run the code as I understand that this would involve (re)building mathlib, which is not something I can do right now. What are your thoughts on Leni Aniva's comment over in [this lean4-nix issue](https://github.com/lenianiva/lean4-nix/issues/115#issuecomment-3941479293) that I see you've commented on:
> IMO building Mathlib in Nix doesn't make much sense since Lean's primary task here is to check the correctness of math proofs rather than produce some artefact. We also cannot take advantage of `lake exe cache get`

Is there any way to make use of `lake exe cache get` for Mathlib? I cannot think of any, but wondered if you had any ideas.

How long would the expected build time of this be? Is building Mathlib too computationally heavy a task to reasonably expect the servers that build Nixpkgs packages to do? How does it compare to other Nixpkgs packages' build times?

How easily could it be extended to other libraries, e.g. [CSLib](https://github.com/leanprover/cslib)?
