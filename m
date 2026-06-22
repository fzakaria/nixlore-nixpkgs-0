From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.attrsets.concatMapAttrs: rewrite for efficiency
Date: Mon, 22 Jun 2026 14:50:54 +0000
Message-ID: <534062.c4769590904@nixpkgs.nixlore.dev>
In-Reply-To: <534062@nixpkgs.nixlore.dev>
References: <534062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534062#issuecomment-4769590904
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Changing it will almost certainly break someone's use-case, even that's an out-of-tree useage. Or at least cause undefined changes in behaviour. The question is whether or not that is a problem; I'm unclear on whether these kinda undocumented behaviours are considered a "stable API" for out-of-tree users?

For now, I'd prefer to keep the reverseList, and consider dropping it in a future PR.
