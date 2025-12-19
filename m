From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: remove nixosTests
Date: Fri, 19 Dec 2025 17:48:22 +0000
Message-ID: <470182.c3675977156@nixpkgs.nixlore.dev>
In-Reply-To: <470182@nixpkgs.nixlore.dev>
References: <470182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470182#issuecomment-3675977156
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This isn't why the package rebuilds. It's because every NixOS system includes it in its closure.

Yes I know, but how do you explain that there are no more tags for `10.rebuild-nixos-tests`?

Compare with this PR for example: https://github.com/NixOS/nixpkgs/pull/464490.
