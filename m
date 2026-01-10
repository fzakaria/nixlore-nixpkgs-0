From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetrd: 1.0.4 -> 1.3.1-1, modify module
Date: Sat, 10 Jan 2026 10:31:08 +0000
Message-ID: <478196.r3646685827@nixpkgs.nixlore.dev>
In-Reply-To: <478196@nixpkgs.nixlore.dev>
References: <478196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478196#pullrequestreview-3646685827
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welcome to nixpkgs! Looks good overall, just a few things. The second commit should also be prefixed with `nixos/tetrd` rather than `nixos/services.tetrd` (see the [conventions](https://github.com/NixOS/nixpkgs/blob/master/nixos/README.md#commit-conventions)), and the PR should be renamed to something like `tetrd: 1.0.4 -> 1.3.1-1, modify module`.

PS: Since the package has no listed maintainers, would you consider becoming one? If you care about the package it's a great way to contribute, see https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
