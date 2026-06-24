From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Revert "staging-nixos merge for 2026-06-19"
Date: Wed, 24 Jun 2026 09:04:19 +0000
Message-ID: <534864.c4787613219@nixpkgs.nixlore.dev>
In-Reply-To: <534864@nixpkgs.nixlore.dev>
References: <534864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534864#issuecomment-4787613219
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The xdg channel-blocker doesn't seem to have a solution for now without rebuilding all tests.  So the fastest way to get a channel update is to revert to state before the last `staging-nixos` merge (except non-default kernel updates) and redo test rebuilds in the next staging-nixos iteration.
