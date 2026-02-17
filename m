From: "nwf" <nwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: networkmanager
Date: Tue, 17 Feb 2026 21:48:39 +0000
Message-ID: <491458.c3917251098@nixpkgs.nixlore.dev>
In-Reply-To: <491458@nixpkgs.nixlore.dev>
References: <491458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491458#issuecomment-3917251098
X-GitHub-Login: nwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the package already has a `postFixup` hook that hauls in the docs and manpages from `buildPackages.networkmanager` when doing cross-build, so I _think_ that (`-Dman=...`) would just be keeping the status quo ante.  I'll raise a PR.
