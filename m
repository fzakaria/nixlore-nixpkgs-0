From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/50] COSMIC stable
Date: Thu, 11 Dec 2025 12:39:33 +0000
Message-ID: <469745.c3641734419@nixpkgs.nixlore.dev>
In-Reply-To: <469745@nixpkgs.nixlore.dev>
References: <469745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469745#issuecomment-3641734419
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

simalar tests to before:

on nixos-unstable (https://github.com/NixOS/nixpkgs/commit/addf7cf5f383a3101ecfba091b98d0a1263dc9b8)
revert #464981
cherry-pick #464707
cherry-pick this PR's 50 commits

https://github.com/NixOS/nixpkgs/compare/nixos-unstable...tiiuae:nixpkgs:cosmic-stable
https://github.com/tiiuae/ghaf/pull/1632

The revert and first cherry-pick are needed for cross-compiled rust settings see #465948

The cosmic DE (cosmic stable) builds on aarch64 (native), aarch64 (cross), and x86-64.
Automated smoke tests pass on all x86 platforms.
Manual testing does not show any major regressions, at least for the basic use cases.
