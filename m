From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.jujutsu: fix build
Date: Tue, 27 Oct 2026 19:12:01 +0000
Message-ID: <577054.r5672861537@nixpkgs.nixlore.dev>
In-Reply-To: <577054@nixpkgs.nixlore.dev>
References: <577054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577054#pullrequestreview-5672861537
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

nixpkgs-review didn't build the package for me, but I was able to build with `nix build .#pkgsStatic.jujutsu`.

The build didn't work on master but did work with this PR.

It runs fine too.

Reviewed-by: bbigras <bbigras@users.noreply.github.com>
