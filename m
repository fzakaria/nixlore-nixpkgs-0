From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: make compound licenses the default
Date: Tue, 03 Nov 2026 22:23:58 +0000
Message-ID: <568049.c6616944781@nixpkgs.nixlore.dev>
In-Reply-To: <568049@nixpkgs.nixlore.dev>
References: <568049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568049#issuecomment-6616944781
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Couple small things. My LLM says `copyparty` has a bug in this stack.

Ah, yes that's probably due to the commit I previously had which is striked-out in the main comment. I know what the issue + fix are.

Edit: for posterity, the issue was that trying to combine license lists with compound licenses doesn't work. With copyparty that meant adding OR and also converting the list to AND.
