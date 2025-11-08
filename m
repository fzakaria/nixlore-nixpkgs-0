From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] prettier: Add official plugins
Date: Sat, 08 Nov 2025 23:11:59 +0000
Message-ID: <442943.c3507132522@nixpkgs.nixlore.dev>
In-Reply-To: <442943@nixpkgs.nixlore.dev>
References: <442943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442943#issuecomment-3507132522
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I would much rather this use the npm/yarn/pnpm tooling built into nixpkgs, as node2nix-generated files are generally more difficult to maintain. Can this PR use that instead?
> 
> ... Perhaps?... if ya can point me to the instructions, and it ain't too much trouble, I may be able to convert and after it looks good squash the Git-commit-churn ;-)

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/javascript.section.md#buildnpmpackage-javascript-buildnpmpackage has the instructions for packages that rely on npm, and if you scroll down you'll see instructions for pnpm- and yarn-based packages.
