From: "mserajnik" <mserajnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.tuxedo-drivers: 4.20.1 -> 4.25.0
Date: Thu, 05 Nov 2026 09:29:31 +0000
Message-ID: <580808.c6654490027@nixpkgs.nixlore.dev>
In-Reply-To: <580808@nixpkgs.nixlore.dev>
References: <580808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580808#issuecomment-6654490027
X-GitHub-Login: mserajnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#577948 already covers this update and has an approval from a maintainer of tuxedo-drivers. Installing the `hwdb.d` and `modprobe.d` files is new here, so that could go into into a separate PR afterwards if it is wanted.

Also note that with 4.25.0, users of tailord on the InfinityBook Pro AMD Gen9 and Gen10 need #578782 as well, otherwise the CPU gets throttled under load.
