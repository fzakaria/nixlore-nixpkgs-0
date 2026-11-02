From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: ban most LLM prose
Date: Mon, 02 Nov 2026 11:21:31 +0000
Message-ID: <581542.c6575872737@nixpkgs.nixlore.dev>
In-Reply-To: <581542@nixpkgs.nixlore.dev>
References: <581542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581542#issuecomment-6575872737
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_(this comment is me thinking out loud, it is not blocking the PR nor asking it to change direction. my read of the current diff and resulting policy is still very myopic. please do not let it halt forward progress on the PR)_

I agree with this direction in spirit, but i'm not sold on the implementation yet. Explicitly banning all llm prose requires an ever-growing list of exceptions for legitimate use cases, and risks over time in creating a messy, complex and hard to read policy subject to gotchas, rules lawyering and conflicts.

A phrasing I read some time ago that really stuck with me is: _"don't have the llm impersonate you"_. Perhaps instead of banning llm output, we could require contributors to write human words. If they want to additionally dump some llm prose into the comment or pr body, then have them clearly separate it as an _artifact_, be it with a horizontal line, with a `Claude says:`, with a `
` or however else they feel fit.
