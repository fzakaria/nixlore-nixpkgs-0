From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tauon: 9.1.3 -> 10.0.1
Date: Tue, 19 May 2026 14:47:48 +0000
Message-ID: <521640.rc3267231955@nixpkgs.nixlore.dev>
In-Reply-To: <521640.rc3262187914@nixpkgs.nixlore.dev>
References: <521640@nixpkgs.nixlore.dev> <521640.rc3262187914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521640#discussion_r3267231955
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tauon/package.nix b/pkgs/by-name/ta/tauon/package.nix

Looks like tauon doesn't even try lynxpresence now, so it's going to be broken without the pypresence update either way: https://github.com/Taiko2k/Tauon/commit/fa360f5a08b91844d868d015203d2c21001dedd7

Redoing/reviving #438068 and merging that first would seem like a good idea at this point.
