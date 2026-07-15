From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: add AGENTS.md and symlink CLAUDE.md
Date: Wed, 15 Jul 2026 20:03:06 +0000
Message-ID: <534657.c4984783944@nixpkgs.nixlore.dev>
In-Reply-To: <534657@nixpkgs.nixlore.dev>
References: <534657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534657#issuecomment-4984783944
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In it's current form just directing agents to review the human-oriented contributing guidelines misses the best chance you have to inject some LLM-oriented guidelines. Rather than just wave hands at them and hope for the best that they follow the rest of the guidelines, if you do introduce these files I think it would be good to use the chance and spell out exactly what they may not do: they may not speak for the user in any public communication, they may not open PRs without the controlling user having reviewed the contents, etc.

After spelling out what things LLMs are expected *not* to do, then direct them to review the other more general guidelines.
