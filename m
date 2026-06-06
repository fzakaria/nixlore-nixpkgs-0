From: "jeafleohj" <jeafleohj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: 0.136.0 -> 0.137.0
Date: Sat, 06 Jun 2026 17:17:51 +0000
Message-ID: <528330.c4639817279@nixpkgs.nixlore.dev>
In-Reply-To: <528330@nixpkgs.nixlore.dev>
References: <528330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528330#issuecomment-4639817279
X-GitHub-Login: jeafleohj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is already some automation around updates. For example, the `r-ryantm` bot regularly opens version bump PRs based on update scripts. I'm not sure how long it usually takes to pick up a new release and open a PR, though.

Also, updates are not always just hash changes. Occasionally additional packaging or build fixes are needed, so having a PR and review step still makes sense.
