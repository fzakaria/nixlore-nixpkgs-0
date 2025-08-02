From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ludusavi: add rclone dependency
Date: Sat, 02 Aug 2025 00:31:13 +0000
Message-ID: <430220.r3080806933@nixpkgs.nixlore.dev>
In-Reply-To: <430220@nixpkgs.nixlore.dev>
References: <430220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430220#pullrequestreview-3080806933
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

very minor nit: while we're at it, it might be worth swapping out `rustPlatform.buildRustPackage rec {` to `rustPlatform.buildRustPackage (finalAttrs:` [to have the overriding work](https://github.com/NixOS/nixpkgs/issues/315337#issuecomment-2138814370)

Reviewed-by: DieracDelta <DieracDelta@users.noreply.github.com>
