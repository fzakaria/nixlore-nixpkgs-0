From: "ShaddyDC" <ShaddyDC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openusd: 26.03 -> 26.05
Date: Sat, 04 Jul 2026 20:10:17 +0000
Message-ID: <535262.c4883668642@nixpkgs.nixlore.dev>
In-Reply-To: <535262@nixpkgs.nixlore.dev>
References: <535262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535262#issuecomment-4883668642
X-GitHub-Login: ShaddyDC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like vtk is already broken, see https://hydra.nixos.org/build/334162784/log . Last successful build was 2026-05-20, which is before the last openusd update in #497691 was merged.
Rest seems to be working for me.

@NixOS/nixpkgs-merge-bot merge
