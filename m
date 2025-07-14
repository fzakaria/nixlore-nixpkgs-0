From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: rebuild fails when flake modules include path from local non-flake input
Date: Mon, 14 Jul 2025 20:21:34 +0000
Message-ID: <425171.c3070865724@nixpkgs.nixlore.dev>
In-Reply-To: <425171@nixpkgs.nixlore.dev>
References: <425171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425171#issuecomment-3070865724
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please check/post your `flake.lock`. You will see the commit there.

Better yet, change `nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.05";` and try again. If you can still reproduce the issue post the commit, otherwise I can't help you.
