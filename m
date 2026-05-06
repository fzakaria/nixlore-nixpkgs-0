From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] command-not-found: don't require lib.mkForce to set dbPath
Date: Wed, 06 May 2026 14:55:25 +0000
Message-ID: <517324.r4237178846@nixpkgs.nixlore.dev>
In-Reply-To: <517324@nixpkgs.nixlore.dev>
References: <517324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517324#pullrequestreview-4237178846
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi, welcome to nixpkgs! Your commit message needs a little adjustment, since you are modifying a module and not a package, you should use `nixos/*: <message>` like this: `nixos/command-not-found: <message>`. (See [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions))
