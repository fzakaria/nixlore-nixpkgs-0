From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows: run smaller jobs on ubuntu-slim
Date: Tue, 25 Nov 2025 11:12:56 +0000
Message-ID: <464633.c3575096633@nixpkgs.nixlore.dev>
In-Reply-To: <464633@nixpkgs.nixlore.dev>
References: <464633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464633#issuecomment-3575096633
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out one of the actions we use for the periodic merge is a docker-based action that can't run inside this, so the periodic merges need to be reverted. Still looking at the others.
