From: "kimburgess" <kimburgess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] helix: build tree-sitter grammars from source
Date: Sat, 31 Jan 2026 11:18:05 +0000
Message-ID: <452275.c3828171197@nixpkgs.nixlore.dev>
In-Reply-To: <452275@nixpkgs.nixlore.dev>
References: <452275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452275#issuecomment-3828171197
X-GitHub-Login: kimburgess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that improves anything here. Now that's just an [extra layer of indirection](https://github.com/SigmaSquadron/nixpkgs/blob/3562403503f705f700bcbd9b1c1bae1c6641f519/pkgs/build-support/fetchcodeberg/default.nix) which goes `fetchFromCodeberg` -> `fetchFromGitea` -> `fetchFromGithub` and still lands at output like

https://github.com/NixOS/nixpkgs/blob/fbecbb2032376ee9bd3e95c14a3b070cf3f4e079/pkgs/build-support/fetchgithub/default.nix#L60
