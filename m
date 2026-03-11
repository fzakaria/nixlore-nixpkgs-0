From: "stupidcomputer" <stupidcomputer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: antigravity: orphaned processes persist after application exit
Date: Wed, 11 Mar 2026 01:47:14 +0000
Message-ID: <498598.c4035608889@nixpkgs.nixlore.dev>
In-Reply-To: <498598@nixpkgs.nixlore.dev>
References: <498598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498598#issuecomment-4035608889
X-GitHub-Login: stupidcomputer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like this is an issue in upstream. See [here](https://old.reddit.com/r/google_antigravity/comments/1pko2zo/apparently_antigravity_doesnt_close_on_linux_it/) and [here](https://old.reddit.com/r/google_antigravity/comments/1qctiw9/antigravity_freezes_my_highend_desktop_on_linux/).

Maintainers, (@xiaoxiangmoe @Zaczero) could we write a little wrapper that kills all processes on exit somehow? Would that be within our purview?
