From: "MysteryBlokHed" <MysteryBlokHed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] shadcn: 3.7.0 -> 4.11.0
Date: Wed, 22 Jul 2026 21:31:39 +0000
Message-ID: <540893.c5051803305@nixpkgs.nixlore.dev>
In-Reply-To: <540893@nixpkgs.nixlore.dev>
References: <540893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540893#issuecomment-5051803305
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you confirm it's safe to backport? It's a new major release, will users experience significant breakages?

Hm, there do seem to be some nontrivial changes to the CLI interface. The simplest use cases, like initializing shadcn in a project or adding components without any args, seem to be fine, but some flags were removed and outputs changed. So maybe shouldn't be backported

Is the goal to backport packages changed in #529285 and then remove pnpm 9 from stable?
