From: "philipmw" <philipmw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kiro-cli: run all commands through a single FHS environment
Date: Tue, 11 Aug 2026 19:45:04 +0000
Message-ID: <551010.c5258018757@nixpkgs.nixlore.dev>
In-Reply-To: <551010@nixpkgs.nixlore.dev>
References: <551010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551010#issuecomment-5258018757
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review, @dtomvan . I hadn't considered auto-updatability. Now I am seeing that it's a tradeoff between three factors: (A) bot updatability, (B) only one allowlist entry, and (C) gating on the unwrapped derivation. My PR provides **B** and **C**, but not **a**. Sounds like you're saying that **A** is more important than **C**, and I agree. I'll rewrite the PR to keep the unwrapped derivation public but to remove the license declaration from it so that it doesn't require to be added to the unfree allowlist.
