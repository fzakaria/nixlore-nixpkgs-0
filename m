From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update vsrocq
Date: Tue, 13 Jan 2026 12:55:04 +0000
Message-ID: <478436.c3744199349@nixpkgs.nixlore.dev>
In-Reply-To: <478436@nixpkgs.nixlore.dev>
References: <478436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478436#issuecomment-3744199349
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     * The second commit reverts the update to vscoq-language-server from [vscoq -> 2.3.0 & add vsrocq extension  #460186](https://github.com/NixOS/nixpkgs/pull/460186) which broke the package (`vscoq-language-server` should actually be kept frozen at the last version before the renaming, this will also match the version of the frozen / deprecated `maximedenes.vscoq` VS Code extension).

Maybe add a comment there reminding it, to avoid this to happen again?

>     * The last commit adds `vsrocq-language-server` to the `coqPackages` collection. There is no reason for the package not to be listed there. And in fact, despite its name, it actually still depends on `coq`.

It should even be moved to coq-modules since it isn't really a rocq-modules
