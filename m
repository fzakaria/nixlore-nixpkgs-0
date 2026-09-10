From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn-berry: patch `got` dependency
Date: Thu, 10 Sep 2026 15:37:20 +0000
Message-ID: <561938.c5621306909@nixpkgs.nixlore.dev>
In-Reply-To: <561938@nixpkgs.nixlore.dev>
References: <561938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561938#issuecomment-5621306909
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

while i don't have the expertise to review it, i will also note that this patch appears to be an effective backport of this (merged and released) change to upstream got: https://github.com/sindresorhus/got/commit/1e49781eff61a568af68a0f328bb245b2effe9cb. yarn berry just isn't on a new enough got version to be able to take advantage of this.
