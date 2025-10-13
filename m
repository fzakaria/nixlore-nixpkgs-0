From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirtd: Conform to ShellCheck
Date: Mon, 13 Oct 2025 14:21:00 +0000
Message-ID: <451252.c3397740280@nixpkgs.nixlore.dev>
In-Reply-To: <451252@nixpkgs.nixlore.dev>
References: <451252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451252#issuecomment-3397740280
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I prefer actual fix

This implies there's something to fix. [SC2046](https://www.shellcheck.net/wiki/SC2046) description covers this particular use case as an exception. I relied on word splitting with the confidence of QEMU upstream won't switch to distributing firmware descriptor files with spaces or newlines in their names. If this was an area where file naming was up to the user, then I'd agree more defense in exchange of line noise like token would be warranted.
