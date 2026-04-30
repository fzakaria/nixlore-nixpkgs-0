From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: fetch distros at build time
Date: Thu, 30 Apr 2026 18:29:25 +0000
Message-ID: <507728.c4355182833@nixpkgs.nixlore.dev>
In-Reply-To: <507728@nixpkgs.nixlore.dev>
References: <507728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507728#issuecomment-4355182833
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heya coral, thank you for taking that into account and for letting us know! Hopefully the pinned version comes around as that would theoretically make this work well.

For anyone who comes across this PR with regards to the OpenSSL 1.1 issue, coral responded to this in #513122. TLDR, old module unused on Linux that should be removed soon, so we should be able to drop OpenSSL 1.1 when that happens
