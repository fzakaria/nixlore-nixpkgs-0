From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llama-cpp: update to b9503 and use nodejs_latest
Date: Thu, 04 Jun 2026 11:41:08 +0000
Message-ID: <527923.c4621800374@nixpkgs.nixlore.dev>
In-Reply-To: <527923@nixpkgs.nixlore.dev>
References: <527923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527923#issuecomment-4621800374
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm afraid I don't quite get what bundled node you mean here. Do you mean inside the llama-cpp source code?

Node js is clearly already being pulled it at some point already. I'm asking why we need to manually add node 26 to this package. Is it overriding something else?

From what I suspect it is because it is using `nodejs` which is 24, so the better fix imo is to use `nodejs_latest` which is pegged to 26 currently, but the alias will move along with the package.
