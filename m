From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-{rebuild,install}: use system.nix
Date: Sun, 15 Mar 2026 22:40:58 +0000
Message-ID: <493229.c4064069962@nixpkgs.nixlore.dev>
In-Reply-To: <493229@nixpkgs.nixlore.dev>
References: <493229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493229#issuecomment-4064069962
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently this PR takes 2 commits from #389487 that split out the by-attribute from the module build in regards to nixos-install, but doesn't do that for nixos-rebuild, despite #389487 also splits it for nixos-rebuid that this pr supposedly continues work for.

`nixos-rebuild` was removed a few months ago, now there is only `nixos-rebuild-ng`.
