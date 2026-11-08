From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] hdf5: move to pkgs/by-name/
Date: Sun, 08 Nov 2026 16:22:42 +0000
Message-ID: <584675.c6723956996@nixpkgs.nixlore.dev>
In-Reply-To: <584675@nixpkgs.nixlore.dev>
References: <584675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584675#issuecomment-6723956996
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (example [here](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#manual-migration-guidelines) is more readable.)

Yea I know this code pattern, and indeed it should usually work, but it won't allow users to use e.g `hdf5-fortran.override` to further override more arguments of `hdf5` other then the `fortranSupport` argument. I won't mind switching to the simpler version, but I just wanted to make it clear that this is the reason for this pattern. I also won't mind not using `lib.pipe` if that would make things more readable in your opinion.
