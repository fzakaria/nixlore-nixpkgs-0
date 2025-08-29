From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: remove nuget-to-nix
Date: Fri, 29 Aug 2025 01:44:04 +0000
Message-ID: <437744.r3167066189@nixpkgs.nixlore.dev>
In-Reply-To: <437744@nixpkgs.nixlore.dev>
References: <437744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437744#pullrequestreview-3167066189
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

A deprecation error should be added to `aliases.nix` to inform of the removal of `nuget-to-nix` and the suggested upgrade path (nuget-to-json).

Ideally we should've done a release with `lib.warn` as well so people could prepare but I think this step can be skipped since we have been adding the TODO comment ever since.
