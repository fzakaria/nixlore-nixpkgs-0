From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] universal-android-debloater: 1.1.2 -> 1.2.0
Date: Mon, 26 Jan 2026 19:02:21 +0000
Message-ID: <480764.c3801238438@nixpkgs.nixlore.dev>
In-Reply-To: <480764@nixpkgs.nixlore.dev>
References: <480764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480764#issuecomment-3801238438
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The paths in the backtraces contain `/build/universal-android-debloater-1.1.2-vendor` even though the version of the package in the repl is reported as `1.2.0` (at least on nixos-unstable). I assume Rust packaging involves vendoring dependencies?

I've opened #484118 because building upstream does result in a working program.
