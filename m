From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] base24-schemes: init at 0-unstable-2025-11-08
Date: Sat, 30 May 2026 18:11:04 +0000
Message-ID: <525983.c4583651973@nixpkgs.nixlore.dev>
In-Reply-To: <525983@nixpkgs.nixlore.dev>
References: <525983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525983#issuecomment-4583651973
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > maintainer entry needs to be in a separate commit before the `base24-schemas: init ...` with commit message `maintainers: add nyxar77`. What should the `->` in pr title / commit message express? Correct syntax is: `init at {version}`
> 
> yeah i am planning to do after these two packages get accepted first, it doesn't seem logical to add myself to list when i haven't contributed anything

a pr can contain more than one commit. You should move the maintainers entry to another commit and move it before the actual init commit. Otherwise this pr will probably not be merged.
