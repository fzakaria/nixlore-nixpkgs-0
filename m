From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: 1.3.13 -> 1.4.0
Date: Wed, 03 Jun 2026 18:00:41 +0000
Message-ID: <519796.c4615312619@nixpkgs.nixlore.dev>
In-Reply-To: <519796@nixpkgs.nixlore.dev>
References: <519796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519796#issuecomment-4615312619
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This version produces broken binaries in the nix sandbox. See https://github.com/oven-sh/bun/issues/31023.

A solution zo your problem would be to patch the version checks. We do this as well in `opencode`. See https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/op/opencode/package.nix#L94-L99
