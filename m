From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fzf-git-sh: support custom runtime providers for bat and fzf
Date: Fri, 22 May 2026 19:53:13 +0000
Message-ID: <521555.c4522303899@nixpkgs.nixlore.dev>
In-Reply-To: <521555@nixpkgs.nixlore.dev>
References: <521555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/521555#issuecomment-4522303899
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(I'm the maintainer of this package, but not a nixpkgs committer, so take the following with a grain of salt).

Is this AI generated? Everything after the first paragraph sounds like it to me. I think the policy is that you're supposed to acknowledge any non-trivial AI generation (https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md says "... must transparently disclose any non‐trivial use of automation to produce it, including but not limited to LLM‐based AI tools." and the scope includes "issue and vulnerability reports").

I don't understand the point of what you're getting at. Your description says this is already possible, and it should be documented. But that's just generic nix functionality, and I don't see why we'd document it for a specific package. It's also not clear to me where we'd document it.

Do we do anything like this anywhere else in nixpkgs? 

(Biggest pinch of salt part: personally, the whole thing seems like a bad idea to me. If you want to install things with nix, let nix handle the dependencies. If you don't want that, don't install it with nix. I'm happy to be corrected on that though).
