From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types: add arrayOf type
Date: Mon, 13 Oct 2025 15:25:06 +0000
Message-ID: <451499.r3332022497@nixpkgs.nixlore.dev>
In-Reply-To: <451499@nixpkgs.nixlore.dev>
References: <451499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451499#pullrequestreview-3332022497
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Generally approving the idea.

Needs at least two more tests:

- type-merging (an `arrayOf` option declared in two modules)
- defintion-merging (multiple modules adding to the same list, with the final merged length longer than allowed)
