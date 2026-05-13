From: "alfarelcynthesis" <alfarelcynthesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keyd: misc updates
Date: Wed, 13 May 2026 20:57:22 +0000
Message-ID: <519904.c4445152916@nixpkgs.nixlore.dev>
In-Reply-To: <519904@nixpkgs.nixlore.dev>
References: <519904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519904#issuecomment-4445152916
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you use `keyd-application-mapper`, it might also be helpful to get another review on #478140, but that's definitely above and beyond the scope of this PR.

In the spirit of how I handled that PR, if you remove the duplicate `mainProgram` addition (since it's already in #477894), I can approve this one and just rebase the remaining ones as necessary if this one ends up getting merged first.
Let me know if you want to go that way and I can do the testing soon.
