From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] AGENTS.md: init
Date: Thu, 02 Jul 2026 16:31:19 +0000
Message-ID: <536668.c4867992059@nixpkgs.nixlore.dev>
In-Reply-To: <536668@nixpkgs.nixlore.dev>
References: <536668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536668#issuecomment-4867992059
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry, I don't understand your question. I don't use LLMs for anything, if that's what you're asking.

Well, the only use of this file is being a LLM entrypoint. There is nothing to maintain. If it messes up it can be either a documentation gap or a guideline gap, so the idea here is to avoid the LLM to reward hack its way through by telling that LLM autonomy is not welcome and the repo has well defined rules.

Another static check we could introduce to avoid automated slop is a PR check that auto closes PRs that do not have the template on the end part of the PR body, that way it stops being a burden on reviewers as a PR that does not follow the template would be a low hanging fruit slop.

Trivial changes, tbh, are pretty hard for a LLM to get wrong, the way it is is performing great in my tests. It even was able to grok around hooks and stuff, even though the result could be better. I, myself, was essentially guiding it through the solution I was expecting it to achieve.

I even got some first turn merges.

BTW that __structuredAttrs unnoficial guideline should be formalised somewhere, the model was consistently "forgetting" that.

Models can be useful to benchmark the gaps of the documentation, if a model do not follow a guideline it's either the user that forgot to ask to redo the checklist, a documentation gap or the model cut corners reading documentation, which may be a checklist issue.
