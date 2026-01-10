From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] x{init,input,wd,kbcomp}: migrate to pkgs/by-name && xorg.{libXtrap,xtrap}: drop
Date: Sat, 10 Jan 2026 00:37:43 +0000
Message-ID: <470439.r3645952554@nixpkgs.nixlore.dev>
In-Reply-To: <470439@nixpkgs.nixlore.dev>
References: <470439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470439#pullrequestreview-3645952554
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We generally try to avoid reusing pname for fetching and other logic.

Also, there are some unrelated changes in 61fa58ccf30515bb31bd7de5e4c113317edf9023
