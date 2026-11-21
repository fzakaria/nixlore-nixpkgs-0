From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: ban most LLM prose
Date: Sat, 21 Nov 2026 14:31:37 +0000
Message-ID: <581542.c7064154184@nixpkgs.nixlore.dev>
In-Reply-To: <581542@nixpkgs.nixlore.dev>
References: <581542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581542#issuecomment-7064154184
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

understandable, but
- there are already PR & commit rules  in CONTRIBUTING.md (explain why, improve skimmability, etc.). 
would have been better to make  those stricter: keep it short, don't restate the diff, or the PR gets closed .. whether a human or an AI wrote it.
- difficult to enforce, you can only detect when somebody is using a weak setup
- the boundaries are weird .. :line 1 of a commit can be AI, line 3 can't; translating is fine, polishing English isn't; and Transparency still talks about disclosing PR summaries that are now banned.

Better would have been to ban bad PRs (verbose, no rationale), not the tooling

Focus  & effort on what you want to see would have been better
