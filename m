From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mealie: 3.19.2 -> 3.20.0
Date: Wed, 24 Jun 2026 17:01:00 +0000
Message-ID: <534972.r4564281462@nixpkgs.nixlore.dev>
In-Reply-To: <534972@nixpkgs.nixlore.dev>
References: <534972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534972#pullrequestreview-4564281462
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

x86_64 darwin is already broken and the cause is try to build terminal-notifier.

terminal-notifier -> python3Packages.apprise -> mealie (backend?)

I tried to build apprise on x86_64-darwin https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28114989400/job/83251989415

and error seems stay the same.

Reviewed-by: applePrincess <applePrincess@users.noreply.github.com>
