From: "voidlily" <voidlily@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] actionlint: 1.7.12 -> 1.17.0, change fork due to new maintainer
Date: Wed, 09 Sep 2026 19:24:16 +0000
Message-ID: <561437.c5607463545@nixpkgs.nixlore.dev>
In-Reply-To: <561437@nixpkgs.nixlore.dev>
References: <561437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561437#issuecomment-5607463545
X-GitHub-Login: voidlily
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For maintainer stuff, it's mainly being familiar with the nixpkgs conventions and contributing guidelines that are linked at the top of every PR. Big one is that the r-ryantm bot handles auto updates via `nix-update-script` and auto assigns maintainers when it does so, and there's commands maintainers can use to auto merge PRs that are easy version bumps.

https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md#how-to-become-a-maintainer here's the procedures to add yourself as a nixpkgs maintainer, it requires a separate commit, but can be done in the same PR as other changes to the package such as adding yourself as a maintainer of the package.
