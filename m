From: "okwilkins" <okwilkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prime-agent: init at 0.9.8
Date: Mon, 10 Aug 2026 16:56:20 +0000
Message-ID: <550774.c5243347112@nixpkgs.nixlore.dev>
In-Reply-To: <550774@nixpkgs.nixlore.dev>
References: <550774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550774#issuecomment-5243347112
X-GitHub-Login: okwilkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maxbrunet thanks for your suggestions here!

> FYI It is possible to use GHA to test a PR on macOS: https://github.com/Defelo/nixpkgs-review-gha#setup

As you can see it worked a charm. Have been looking for something like that for a while. Extremely helpful!

> With 2, we would need to replace the required version with ${python3.version} here
> 
> https://github.com/PrimeIntellect-ai/prime-agent/blob/be9e2fa0714e7cd1c6bd9bdb1b554d2cc6550387/packages/coding-agent/src/core/kernel/bootstrap.ts#L15
> 
> Otherwise these commands will fail:
> 
> https://github.com/PrimeIntellect-ai/prime-agent/blob/be9e2fa0714e7cd1c6bd9bdb1b554d2cc6550387/packages/coding-agent/src/core/kernel/bootstrap.ts#L733-L734

I agree, you are right and implemented your suggestion. I investigated deeper on this and suggested the above as I had tried a `python314` input, as an example and found that it still worked. uv was using one it had cached from before on my system, so it was a false flag.

All other suggestions were also placed in, thanks for those.
