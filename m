From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dovecot: Fix building with Lua
Date: Thu, 16 Jul 2026 07:12:51 +0000
Message-ID: <539913.r4711311948@nixpkgs.nixlore.dev>
In-Reply-To: <539913@nixpkgs.nixlore.dev>
References: <539913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539913#pullrequestreview-4711311948
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

My last run was on the community builder, not gha.
But I wasn't aware [of this](https://github.com/NixOS/nixpkgs/pull/519492#pullrequestreview-4276431067).
Thanks for the input @Conni2461. I'll merge this ~and open a new issue for the flaky Darwin build.~

Edit: I appears to be an issue with the sandboxed build only: https://github.com/NixOS/nixpkgs/pull/518214#issuecomment-4410888888

Reviewed-by: mrcjkb <mrcjkb@users.noreply.github.com>
