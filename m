From: "d-r-a-b" <d-r-a-b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] command-not-found: don't require lib.mkForce to set dbPath
Date: Tue, 19 May 2026 15:33:29 +0000
Message-ID: <517324.c4489386761@nixpkgs.nixlore.dev>
In-Reply-To: <517324@nixpkgs.nixlore.dev>
References: <517324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517324#issuecomment-4489386761
X-GitHub-Login: d-r-a-b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I think I did it right. Found out I should NOT edit the PR's base branch to `nixos-unstable` since it is merge protected. Makes sense.

Checked with acid-bong's `nix repl` trick, confirmed that I can evaluate a NixOS config against this and boot, as well as see the change in `man configuration.nix`

Anything else needed?
