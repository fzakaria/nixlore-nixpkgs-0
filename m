From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gitui (aarch64-darwin)
Date: Sun, 18 Jan 2026 13:52:08 +0000
Message-ID: <450861.c3765313112@nixpkgs.nixlore.dev>
In-Reply-To: <450861@nixpkgs.nixlore.dev>
References: <450861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450861#issuecomment-3765313112
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed in https://github.com/NixOS/nixpkgs/pull/471083 and https://github.com/NixOS/nixpkgs/pull/481298 (backport, you can track it at https://nixpk.gs/pr-tracker.html?pr=481298)

Tested with `nix run github:NixOS/nixpkgs/da53cbbf55f07e3bbb6a7067a09cc231e3a64f5e#gitui` (`nix-shell -p gitui -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/da53cbbf55f07e3bbb6a7067a09cc231e3a64f5e.tar.gz --run gitui`)
