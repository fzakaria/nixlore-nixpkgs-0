From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] python3Packages.langchain*: fixes and updates; python3Packages.groq: 0.37.1 -> 1.0.0
Date: Thu, 01 Jan 2026 16:01:04 +0000
Message-ID: <474189.c3703850516@nixpkgs.nixlore.dev>
In-Reply-To: <474189@nixpkgs.nixlore.dev>
References: <474189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474189#issuecomment-3703850516
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`langchain-community` is now failing to build both on master and when this branch is applied to master, because its dependency `duckdb-engine` is failing. Because it's not caused by this PR, I'm going to merge this.
