From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Simplify and document team creation
Date: Thu, 01 Oct 2026 23:05:51 +0000
Message-ID: <569160.c5942405533@nixpkgs.nixlore.dev>
In-Reply-To: <569160@nixpkgs.nixlore.dev>
References: <569160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569160#issuecomment-5942405533
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, that's unfortunate.

I see two orthogonal possible points of improvement

1. add more `nixpkgs-maintainers` team-maintainers and/or a way to ping them (neither may be feasible)
2. document a reccomended two-PR approach for team creation, where the first PR creates `lib.teams.foo` and the second PR populates its `github` entry, enabling some velocity.

----

> I see a pending request to make a "coder" team (assuming it's the tool [coder/coder](https://github.com/coder/coder) ?). Does anyone know what that connects to?

I cannot find anything through searching, we could ask in a second issue.
