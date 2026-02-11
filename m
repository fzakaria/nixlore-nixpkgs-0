From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] Set pname and version for all packages exposed in `packages.json`
Date: Wed, 11 Feb 2026 10:02:16 +0000
Message-ID: <485742.c3883417905@nixpkgs.nixlore.dev>
In-Reply-To: <485742@nixpkgs.nixlore.dev>
References: <485742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485742#issuecomment-3883417905
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 

> also that `pname` fallsback to `name` makes it sometimes contain information other than package name.

Would having `pname` default to `lib.getName` be a better solution, then?


> Repology filters out packages that have an empty `version`.

That's reasonable, if they choose not to display "unversioned" packages.
