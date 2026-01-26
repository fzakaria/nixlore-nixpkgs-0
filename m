From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] or-tools: fix python installation in sandbox
Date: Mon, 26 Jan 2026 07:49:49 +0000
Message-ID: <483150.c3798279228@nixpkgs.nixlore.dev>
In-Reply-To: <483150@nixpkgs.nixlore.dev>
References: <483150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483150#issuecomment-3798279228
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you please remove the changes related to `magic-vlsi` ? It is very confusing to review since you opened many PRs (e.g., #483019).

Unfortunately "nix review" just works with both applied, this one and the magic-vlsi fix.
I could do a or-tool-magic-vlsi integration branch to check whether it works but then you can't do a nix review here.
I'd be happy to do all the necessary steps to make you happy, just tell me how.
Right now the order to fix it all would be:
or-tools
magic-vlsi fix
librelane

Then:

magi-vlsi update
klayout
verilator
abc

All my pull requests: https://github.com/NixOS/nixpkgs/pulls/gonsolo
