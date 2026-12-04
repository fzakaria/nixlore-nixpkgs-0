From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multiple-outputs.sh: move gi-docgen docs automatically
Date: Fri, 04 Dec 2026 13:22:42 +0000
Message-ID: <482888.c7412794735@nixpkgs.nixlore.dev>
In-Reply-To: <482888@nixpkgs.nixlore.dev>
References: <482888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482888#issuecomment-7412794735
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, I cannot reproduce that. On [551de28](https://github.com/NixOS/nixpkgs/commit/551de28542cb96505cc09dd97dae3bd732a70253) (plus cherry-picked [e3e93a8](https://github.com/NixOS/nixpkgs/commit/e3e93a80b81f03e0ef4092a9b1b5051fdf970286) and [bf97e4a](https://github.com/NixOS/nixpkgs/commit/bf97e4a5d02f5c479808773df627ccc752af30f0), otherwise dependencies of glib don't build), glib fails to build for the same reason. According to the PR timeline, [551de28](https://github.com/NixOS/nixpkgs/commit/551de28542cb96505cc09dd97dae3bd732a70253) is the head of the PR before your comment.

Actually, now on pc and I notice I did a nixpkgs-review on many packages https://github.com/NixOS/nixpkgs/pull/482888#pullrequestreview-5737875666 so it should not have been possible for me to check out the wrong PR.
I don't have access to the machine where I ran it from right now but my clipboard shows the whole `nixpkgs-review 482888 ...` command, so I should not have manually joined the `nixpkgs-review 482888` and the `-p`s together when commenting.
🤔 🤔 
But in any case the PR seems to have been tested but what matters now is that it's broken
