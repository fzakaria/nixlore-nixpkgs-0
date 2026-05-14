From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] stdenv: linux: simplify bootstrap by inheriting per-stage packages
Date: Thu, 14 May 2026 03:51:03 +0000
Message-ID: <519965.c4447325643@nixpkgs.nixlore.dev>
In-Reply-To: <519965@nixpkgs.nixlore.dev>
References: <519965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519965#issuecomment-4447325643
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now stdenv propagates many unwanted deps, drafting

UPD: Fixed, nix-buld -A hello works
