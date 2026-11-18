From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: document reverts and merge disagreements
Date: Wed, 18 Nov 2026 09:23:08 +0000
Message-ID: <589077.c6974358266@nixpkgs.nixlore.dev>
In-Reply-To: <589077@nixpkgs.nixlore.dev>
References: <589077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589077#issuecomment-6974358266
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A revert is justified in the following cases:

General note: I'd _personally_ prefer to be more concise.  In particular, it seems like the policy is trying listing _all_ particular cases when a revert is suitable.  You can also see a few threads below which point out more missing sub-cases.

To me, revert (as you describe it here) is just mitigating the mistake of merging some change.  Trying to document what should(not) be merged in the revert section feels like a weird approach.  **If** we want to document this, let's formulate it more like a merge checklist.  And sure, we may mitigate "wrong" merges by reverts (if they don't make the situation even worse) or by other means; it seems difficult to formalize this exhaustively.

We also frequently do _other_ kinds of reverts.  For example, we applied a workaround at some point and later the workaround is no longer needed, so we revert the commit which introduced the workaround (with some comment preferably).  With this example as illustration, I really hope that this policy won't be trying to ban other reverts than described on some list.

_Conciseness_ mentioned above: it feels like if we continue treating the policy documents like in this PR, they will become monstrous, and I'm not convinced that it's worth the benefits.  I assume that all contributors are expected to read and understand all of such documents and changes to them, right?  (like, in person, not through some LLM)
