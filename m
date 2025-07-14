From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: rebuild fails when flake modules include path from local non-flake input
Date: Mon, 14 Jul 2025 22:08:12 +0000
Message-ID: <425171.c3071179981@nixpkgs.nixlore.dev>
In-Reply-To: <425171@nixpkgs.nixlore.dev>
References: <425171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425171#issuecomment-3071179981
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now it seems to happen on both the original and the rewrite, when it didn't before. I'm going to close the issue for now and look into it some more.

This is what I imagined. If anything maybe this is a nix regression, not an issue in `nixos-rebuild(-ng)`.
