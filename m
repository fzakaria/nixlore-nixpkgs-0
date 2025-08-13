From: "heichro" <heichro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epson-inkjet-printer-workforce-840-series: init at 1.0.0
Date: Wed, 13 Aug 2025 19:34:29 +0000
Message-ID: <428670.rc2274424913@nixpkgs.nixlore.dev>
In-Reply-To: <428670.rc2264701733@nixpkgs.nixlore.dev>
References: <428670@nixpkgs.nixlore.dev> <428670.rc2264701733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428670#discussion_r2274424913
X-GitHub-Login: heichro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epson-workforce-840-series/package.nix b/pkgs/by-name/ep/epson-workforce-840-series/package.nix

Oh yes, that's right.

Somehow I got a little confused: All other Epson drivers in `pkgs/by-name/ep/` seem to have removed the `inkjet-printer` part from the `pname` and used `pkgs/by-name/ep/epson-foobar/` and not `pkgs/by-name/ep/epson-inkjet-printer-foobar/`, so I also used `pkgs/by-name/epson-workforce-840-series/`, but did not shorten the `pname`.

So, what is better? Leave the `inkjet-printer` part in the package name as in the rpm package or in the AUR package, or follow the other Epson nixpkgs derivations and choose `epson-workforce-840-series` as the `pname`?

Is there a guideline? A preferred naming scheme?

Thanks in advance.
