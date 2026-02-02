From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipse: 1.1.0 -> 1.2.1
Date: Mon, 02 Feb 2026 11:15:30 +0000
Message-ID: <484504.r3738782799@nixpkgs.nixlore.dev>
In-Reply-To: <484504@nixpkgs.nixlore.dev>
References: <484504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484504#pullrequestreview-3738782799
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should probably be split into 3 commits:
- update
- refactor (The creation of the let looks very redundant to me, these seem all like things that can be inline)
- adding of enable options
