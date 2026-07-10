From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sdl3: fix testprocess async exec failure on aarch64
Date: Fri, 10 Jul 2026 11:14:29 +0000
Message-ID: <538641.c4934719361@nixpkgs.nixlore.dev>
In-Reply-To: <538641@nixpkgs.nixlore.dev>
References: <538641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538641#issuecomment-4934719361
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whether i like AI or not is is not the reason for my pre-emptive :x:, I'm more than happy to dismiss it when my concerns are addressed.

My concerns were about whether the patch is nefarious or not, and whether the motivation behind it was hallucinated. While I have not confirmed whether this behavior with binfmt emulation actually happens or not, I have confirmed that your revised "Reproduction" section was incorrect.

I'm sorry for not voicing these concerns explicitly and instead going about it in a roundabout way. I opted to do it this way since the PR body struck me as AI authored, and with how LLM responses tend to skew towards appeasement rather than necessarily being truthful.

How i now understand your SDL patch, it seems like a relaxation of the behavior it tries to test for, with an added slight chance of unwanted side-effects on the host. This is fine if necessary, but if the motivation was hallucinated I intended to raise a concern upstream. I do not think that is now necessary.

> Can we merge the PR if I amend the commit?

I will dismiss my :x: in this case
