From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/*: fix docs to use "returns" instead of "return"
Date: Mon, 06 Oct 2025 12:30:16 +0000
Message-ID: <442388.c3371402777@nixpkgs.nixlore.dev>
In-Reply-To: <442388@nixpkgs.nixlore.dev>
References: <442388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442388#issuecomment-3371402777
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [Stunkymonkey] if you're down for it. It happily accept more PRs to improve docs consistency regarding this (or other) topics 😃 this is very valuable 👍

Any way to semi-automate this? What about the following procedure:

1. Extract first word from each function documentation.
2. Keep only unique words.
3. Manually or somehow semi-automatically define word mappings, like `return -> returns`.
4. Apply word mapping to function documentations.

Assuming the word collection from (3) should be fairly low, this sounds possible.
