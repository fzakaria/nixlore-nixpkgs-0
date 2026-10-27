From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rauthy: 0.36.2 -> 0.37.2
Date: Tue, 27 Oct 2026 21:42:06 +0000
Message-ID: <577676.r5674804124@nixpkgs.nixlore.dev>
In-Reply-To: <577676@nixpkgs.nixlore.dev>
References: <577676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577676#pullrequestreview-5674804124
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

upstream changelog looks okay, and the packaging changes here do seem to match the `justfile` upstream. tested spinning up a quick single-node instance on my local machine and it seems to work, though i didn't do the full setup process. there are some breaking changes/migrations which require care, but i don't think there's much we can do for that here in nixpkgs (they're the responsibility of the service handling the deployments), so let's go for it. welcome to nixpkgs, and thanks :3

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
