From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: Fix dangling symlinks build failure
Date: Mon, 21 Jul 2025 17:14:37 +0000
Message-ID: <426971.c3097646819@nixpkgs.nixlore.dev>
In-Reply-To: <426971@nixpkgs.nixlore.dev>
References: <426971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426971#issuecomment-3097646819
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This just makes it go back to working like it always worked before #411775 added the new check for symlinks to `/build`. If someone understands our Ruby infrastructure well enough to figure out where the dangling symlink `/nix/store/3dk342zzl3s5v5jgaj4xh0abxq5mabdc-ruby3.3-vagrant-2.4.3/nix-support/gem-meta/spec` → `/build/vagrant-2.4.3/vagrant.gemspec` is coming from, I welcome any advice on cleaning it up properly. But for now, it isn’t causing any real problems and this lets me keep doing work.
