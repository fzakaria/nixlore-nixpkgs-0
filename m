From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] COSMIC Beta 8
Date: Mon, 01 Dec 2025 16:27:59 +0000
Message-ID: <465945.c3597518651@nixpkgs.nixlore.dev>
In-Reply-To: <465945@nixpkgs.nixlore.dev>
References: <465945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465945#issuecomment-3597518651
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on nixos-unstable (2d293cbfa5a793b4c50d17c05ef9e385b90edf6c)
revert #464981
cherry-pick #464707
cherry-pick this PR's 25 commits

The revert and first cherry-pick are needed for cross-compiled rust settings see #465948

The cosmic DE (cosmic beta 8) builds on aarch64 (native), aarch64 (cross), and x86-64, automated smoke tests pass on all platforms. Manual testing does not show any major regressions, at least for the basic use cases.
