From: "sophronesis" <sophronesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nirimod: init at 0-unstable-2026-07-27
Date: Thu, 30 Jul 2026 07:23:39 +0000
Message-ID: <511328.c5127884346@nixpkgs.nixlore.dev>
In-Reply-To: <511328@nixpkgs.nixlore.dev>
References: <511328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511328#issuecomment-5127884346
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vikanezrimaya fixed - force-pushed with the proper trailer:
```
Assisted-by: Claude Code (claude-opus-4-7)
```
context, not an excuse: the commit here dates from 2026-05-08, and the policy landed on master on 2026-05-18 in #514587 - so when this was written the only trailer my harness emitted was `Co-Authored-By`. that's why it looked the way it did, but you're right that it needed fixing regardless since the policy applies to the PR as it stands now.

i kept the `Co-Authored-By` line alongside the new trailer, since the policy says it doesn't *satisfy* the requirement rather than that it's disallowed. happy to drop it if you'd prefer only `Assisted-by:`.

on the "make sure your agent does not violate these in the future" point - two things done:

- went through the rest of my open PRs and added the trailer to every commit: #518025, #507228, #507227, #505419, #501444, #499296, #497257. worth noting #505419 has commits from 2026-06-08 that genuinely postdate the policy - that one was just me not keeping up, no timing excuse.
- added the policy to my repo-local agent instructions (tool name + model id, per-commit including trivial ones, and the separate-disclosure rule for PR bodies/comments) so this is emitted automatically from here on.

thanks for the catch, and for reviewing the actual code separately from the process issue.

---

disclosure per the same policy, which asks that review comments be disclosed separately to commits: this comment was drafted with Claude Code (claude-opus-5).
