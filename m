From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docs: Remove maintainer callouts for implementation from user facing docs
Date: Wed, 21 Oct 2026 22:23:37 +0000
Message-ID: <576904.c6327869043@nixpkgs.nixlore.dev>
In-Reply-To: <576904@nixpkgs.nixlore.dev>
References: <576904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576904#issuecomment-6327869043
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes comments are not rendered.

Looking at the todo-comments there most of them got introduced in some commits ~4 years ago. Instead of surfacing the incomplete work as issues and tagging the haskell team or the doc team, the whole backlog lives in comments, where nobody reading the rendered docs sees it.

Issues would have a [project board](https://github.com/orgs/NixOS/projects/15) for those items. Code comments explain things about code. todo-comments should be issues - but I'm not trying to enforce a rule here. The haskell section just has an unusually high concentration of them.

> arguably a historical mistake in the history of computing

Fair, it doesn't fit this issue. I'll remove it from the list.

Still a better formulation would be to simply state facts without judgement
For example:

> Tools that require a fixed target platform at build time ... Nixpkgs avoids a target platform where it can, and supports it where these tools require it.
