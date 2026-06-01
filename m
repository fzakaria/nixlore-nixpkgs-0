From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openjdk: segfault in ObjectSynchronizer::inflate
Date: Mon, 01 Jun 2026 19:28:20 +0000
Message-ID: <526834.c4595796468@nixpkgs.nixlore.dev>
In-Reply-To: <526834@nixpkgs.nixlore.dev>
References: <526834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526834#issuecomment-4595796468
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if Elasticsearch will ever grow beyond Java 11.

Could you check if you can reproduce the issue on Nixpkgs commit https://github.com/NixOS/nixpkgs/commit/5870c95dfa8e1bf6a838631b7ab18266143895fd?

That's the commit before the recent OpenJDK 11 bump, there may have been a regression in the patch version.
