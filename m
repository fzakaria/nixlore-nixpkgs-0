From: "samueldr-at-cyberus" <samueldr-at-cyberus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/eval: Un-parallelize misc, fixing check, and add modules meta check
Date: Tue, 27 Jan 2026 02:59:43 +0000
Message-ID: <484265.c3802800979@nixpkgs.nixlore.dev>
In-Reply-To: <484265@nixpkgs.nixlore.dev>
References: <484265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484265#issuecomment-3802800979
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good news, turns out going for the simpler solution (the revert) is simpler and [it successfully failed](https://github.com/NixOS/nixpkgs/actions/runs/21382619257/job/61552458278).

Good news, it [looks like it's still failing](https://github.com/NixOS/nixpkgs/actions/runs/21382786337/job/61553006347?pr=484265) because I apparently messed-up in #484259 and left a change uncommited :upside_down_face:. And this is why CI matters.
