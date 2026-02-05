From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gopro-tool: move overrides to package.nix, modernize
Date: Thu, 05 Feb 2026 15:21:27 +0000
Message-ID: <485675.r3757785930@nixpkgs.nixlore.dev>
In-Reply-To: <485675@nixpkgs.nixlore.dev>
References: <485675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485675#pullrequestreview-3757785930
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compared with when I last reviewed, the commit now mixes several unrelated changes. Per the [nixpkgs commit conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions), each logical change should be split into its own commit. That keeps the history clean and makes the review process much easier. In this case, it could be separated roughly as:

1. Moving the package into `pkgs/by-name`
2. Enabling `strictDeps` and `structuredAttrs`
3. Adding `passthru.tests`
4. Updating `0-unstable-2024-04-18` → `1.18`

Once that's resolved, the overall diff looks good to me. However, since the scope has grown from “move to by-name” into a broader “update and cleanup,” I'd prefer to get the maintainer's ACK before merging.
