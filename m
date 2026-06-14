From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemmy-server: 0.19.18 -> 0.19.19
Date: Sun, 14 Jun 2026 02:40:11 +0000
Message-ID: <531402.c4700486128@nixpkgs.nixlore.dev>
In-Reply-To: <531402@nixpkgs.nixlore.dev>
References: <531402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531402#issuecomment-4700486128
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I got it. Previously it didn't run `postInstall`.
https://github.com/NixOS/nixpkgs/blob/be130c69a6ba10a9f8e05b8ab140f0f3bdc0a24e/pkgs/servers/web-apps/lemmy/server.nix#L69-L71

I changed it run conditionally https://github.com/NixOS/nixpkgs/commit/e95a3a72d36e7cfa32963c638254ba1a747911e9 - now it succeeds.

https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27485551232
