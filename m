From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.compressed-tensors: 0.18.0 -> 0.20.1
Date: Wed, 02 Dec 2026 18:15:56 +0000
Message-ID: <593310.c7354248136@nixpkgs.nixlore.dev>
In-Reply-To: <593310@nixpkgs.nixlore.dev>
References: <593310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593310#issuecomment-7354248136
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage I disabled the failing tests on aarch64-linux (`could not initialize cpuinfo`). If I recall correctly, `cpuinfo` reads a directory that's not available in the build sandbox (on aarch64-linux only) so disabling the tests is the only option.
