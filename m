From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-mail: fix 16 KB page size on ARM systems
Date: Sun, 03 Aug 2025 14:55:19 +0000
Message-ID: <426090.c3148477285@nixpkgs.nixlore.dev>
In-Reply-To: <426090@nixpkgs.nixlore.dev>
References: <426090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426090#issuecomment-3148477285
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can someone take a look? Would be bummer if other PRs will collide with this change, it's just aligning with the upstream packaging. @happysalada 🙏🏼 

Previous attempts to resolve jmalloc issues on ARM were using the `jmalloc-sys` package which was introduced in nixpkgs to deal with that topic altogether:
* PR introducing jmalloc-sys package, with the motivation of the page size topic on ARM: https://github.com/NixOS/nixpkgs/issues/202863
* PR that switched to `jmalloc-sys`: https://github.com/NixOS/nixpkgs/pull/409024
* which was later reverted: https://github.com/NixOS/nixpkgs/pull/414235
