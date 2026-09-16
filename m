From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimp: 3.2.4 -> 3.2.6
Date: Wed, 16 Sep 2026 11:14:34 +0000
Message-ID: <562061.c5696543139@nixpkgs.nixlore.dev>
In-Reply-To: <562061@nixpkgs.nixlore.dev>
References: <562061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562061#issuecomment-5696543139
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bddvlpr I haven't looked at the nix expression for gimp, but if technically possible, I think you should consider moving this package to by-name such that in the future you can use the merge bot to merge version bump PRs without needing to wait for a committer.
