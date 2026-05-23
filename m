From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langgraph-experimental: drop
Date: Sat, 23 May 2026 17:28:05 +0000
Message-ID: <523292.c4526074265@nixpkgs.nixlore.dev>
In-Reply-To: <523292@nixpkgs.nixlore.dev>
References: <523292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523292#issuecomment-4526074265
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checking:
1. No other packages depend on this, even optionally.
2. https://github.com/langchain-ai/langchain-experimental/issues/87 shows that there's no alternative we should support.
3. No upstream `langchain` code depends on this.

@mrdev023 this is good to drop. Do you want to update this PR to do that?
