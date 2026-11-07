From: "MagicRB" <MagicRB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave, brave-origin: drop
Date: Sat, 07 Nov 2026 10:25:23 +0000
Message-ID: <582838.c6705595625@nixpkgs.nixlore.dev>
In-Reply-To: <582838@nixpkgs.nixlore.dev>
References: <582838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582838#issuecomment-6705595625
X-GitHub-Login: MagicRB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why don't you drop Nyxt? It's browser, and has no maintainers too. or is nyxt 3.12.0 (released 2024) safe for unsuspecting users?

nyxt relies on webkitgtk which is technically the browser and that has maintainers. ie nyxt gets security fixes even if nyxt itself doesn't get updated. same cannot be said for brave. If we treat nyxt as a browser, than anything that depends on electron or webkitgtk is a browser, including steam, discord, slack, signal and many more, which doesn't make any sense. If anything Brave is even more problematic because it's fully proprietary and doesn't benefit from dependency updates at all.
