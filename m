From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] antigravity: 1.11.3-6583016683339776 -> 1.11.3
Date: Wed, 19 Nov 2025 05:01:29 +0000
Message-ID: <463071.r3480832362@nixpkgs.nixlore.dev>
In-Reply-To: <463071@nixpkgs.nixlore.dev>
References: <463071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463071#pullrequestreview-3480832362
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It's a solid improvement, but why Node.js? It seems like you could just do it all in a shell script with some small changes.

Node.js adds unnecessary complexity, like .gitignore, dependency versioning, and script verbosity.
