From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [release-25.05] python3Packages.keras: 3.9.2 -> 3.11.3, backport security patches
Date: Sat, 01 Nov 2025 15:49:46 +0000
Message-ID: <457029.c3476475444@nixpkgs.nixlore.dev>
In-Reply-To: <457029@nixpkgs.nixlore.dev>
References: <457029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457029#issuecomment-3476475444
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patches for CVE-2025-12058 (https://github.com/keras-team/keras/commit/61ac8c1e51862c471dee7b49029c356f55531487) and CVE-2025-12060 (https://github.com/keras-team/keras/commit/47fcb397ee4caffd5a75efd1fa3067559594e951) apply cleanly on top of 3.11.3. If I'm reading the changelogs correctly, there are breaking changes only in 3.12.0 so we could bump stable to 3.11.3 with the security patches.

Also can we cherry-pick the upgrade patches from unstable instead of squashing the set of patches?
https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests
