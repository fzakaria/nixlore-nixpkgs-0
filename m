From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpm_*: various updates
Date: Fri, 20 Nov 2026 22:08:55 +0000
Message-ID: <569968.c7051797835@nixpkgs.nixlore.dev>
In-Reply-To: <569968@nixpkgs.nixlore.dev>
References: <569968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569968#issuecomment-7051797835
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gepbird What do you think? Should we update all affected hashes and ship it? We could also just immediately deprecate all prior fetcher versions and make people use a new one which just disables all the workarounds I had been building over the last little while.

Or we just don't update until we have a better fetcher, like #531657
