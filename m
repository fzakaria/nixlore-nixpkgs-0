From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rxvt-unicode: fix build
Date: Sun, 04 Oct 2026 08:22:34 +0000
Message-ID: <568978.c5978069358@nixpkgs.nixlore.dev>
In-Reply-To: <568978@nixpkgs.nixlore.dev>
References: <568978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568978#issuecomment-5978069358
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My mistake. `rxvt` terminfo would only need `gcc15` when it's missing from the cache. (~after this pr merges)
