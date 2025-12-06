From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] build-support/php: improve PHP builder stability
Date: Sat, 06 Dec 2025 12:47:11 +0000
Message-ID: <459254.c3620194448@nixpkgs.nixlore.dev>
In-Reply-To: <459254@nixpkgs.nixlore.dev>
References: <459254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459254#issuecomment-3620194448
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re. your comment in discourse:

> Option 1: Use the --download-only flag, while keeping in mind that its structure may change without notice. This doesn’t fully solve the problem. It might also be worth investigating whether Composer downloads archives (ZIPs) directly from GitHub, as that could introduce another potential source of variability.
> Option 2: Follow the approach I outlined in https://discourse.nixos.org/t/reinforcements-for-php-maintenance-needed/71794/6: use the --no-autoload flag and remove the vendor/bin directory.

IIRC `--download-only` unpacks the ZIP contents and the zips themselves are not stable, but their contents are, no?

Anyways cc @seldaek do you have a recommendation on this?
