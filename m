From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multiple-outputs.sh: move gi-docgen docs automatically
Date: Fri, 04 Dec 2026 11:32:59 +0000
Message-ID: <482888.c7410242376@nixpkgs.nixlore.dev>
In-Reply-To: <482888@nixpkgs.nixlore.dev>
References: <482888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482888#issuecomment-7410242376
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I cannot reproduce that. On https://github.com/NixOS/nixpkgs/commit/551de28542cb96505cc09dd97dae3bd732a70253 (plus cherry-picked e3e93a80b81f03e0ef4092a9b1b5051fdf970286 and bf97e4a5d02f5c479808773df627ccc752af30f0, otherwise dependencies of glib don't build), glib fails to build for the same reason. According to the PR timeline, https://github.com/NixOS/nixpkgs/commit/551de28542cb96505cc09dd97dae3bd732a70253 is the head of the PR before your comment.
