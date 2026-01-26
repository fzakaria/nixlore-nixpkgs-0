From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Policy for closing abandoned PRs
Date: Mon, 26 Jan 2026 17:01:46 +0000
Message-ID: <484075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484075
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somewhat related: https://github.com/NixOS/nixpkgs/issues/427163

In my opinion, open pull requests that have unaddressed suggestions and were not updated by the author for a long time should be closed to make the discovery of PRs that are ready to review easier. Any maintainer can already close PRs and this is often exercised in case of duplicates or superseded PRs but closing due to inactivity seems to be rare. To encourage this I would propose adding something along the following criteria in the docs to make the expectations in this regard clear:

> If PR
> - is not a draft
> - was marked as stale by the bot
> - has suggestion for changes that were unaddressed by the author
> 
> then it may be closed.

The last point is subjective so I do not propose to add any automation at this point, the addition in docs is so that maintainers can point to some authoritative document when closing such PRs. Since reopening is very easy (just click the button) I would avoid any procedures with prior warnings, just note in a closing message that they are free to reopen.

Examples of PRs that I think should be closed according to the above criteria:

- https://github.com/NixOS/nixpkgs/pull/153356
- https://github.com/NixOS/nixpkgs/pull/348944
- https://github.com/NixOS/nixpkgs/pull/412192
- https://github.com/NixOS/nixpkgs/pull/412487
- https://github.com/NixOS/nixpkgs/pull/413215
- https://github.com/NixOS/nixpkgs/pull/420574
- https://github.com/NixOS/nixpkgs/pull/426678
- https://github.com/NixOS/nixpkgs/pull/426684

---
GitHub: https://github.com/NixOS/nixpkgs/issues/484075
