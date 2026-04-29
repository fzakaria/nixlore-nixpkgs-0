From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains.jdk: 21.0.9-1163.86 -> 25.0.2-b329.72
Date: Wed, 29 Apr 2026 19:52:20 +0000
Message-ID: <485812.c4347029776@nixpkgs.nixlore.dev>
In-Reply-To: <485812@nixpkgs.nixlore.dev>
References: <485812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485812#issuecomment-4347029776
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This doesn't really make sense. When it's backportable, we can also merge it now as it's not breaking then or otherwise important enough.
> 
> This fixes broken behavior and usage is likely limited to JetBrains IDEs and we provide them together.

Still the remainder question is it still okay to merge. Because I am confused about the release-schedule saying breaking changes in the pr and then this pr saying this is a breaking change then in a comment saying it's not.

The end question is this pr actually a breaking change that can a be blocked at 26.05 and b. blocked from backporting? If the answer is yes it should be blocked else it's okay to merge.
