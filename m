From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findutils: Fix gnulib test failure on ppc64
Date: Sat, 03 Jan 2026 05:12:39 +0000
Message-ID: <476260.c3706755785@nixpkgs.nixlore.dev>
In-Reply-To: <476260@nixpkgs.nixlore.dev>
References: <476260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476260#issuecomment-3706755785
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream gnulib commits are listed in the patch's header.

- [`55a366a06fbd98bf13adc531579e3513cee97a32`](https://gitweb.git.savannah.gnu.org/gitweb/?p=gnulib.git;a=commit;h=55a366a06fbd98bf13adc531579e3513cee97a32)
- [`65ed9d3b24ad09fd61d326c83e7f1b05f6e9d65f`](https://gitweb.git.savannah.gnu.org/gitweb/?p=gnulib.git;a=commit;h=65ed9d3b24ad09fd61d326c83e7f1b05f6e9d65f)
- [`ce8e9de0bf34bc63dffc67ab384334c509175f64`](https://gitweb.git.savannah.gnu.org/gitweb/?p=gnulib.git;a=commit;h=ce8e9de0bf34bc63dffc67ab384334c509175f64)
- [`6164b4cb0887b5331a4e64449107decd37d32735`](https://gitweb.git.savannah.gnu.org/gitweb/?p=gnulib.git;a=commit;h=6164b4cb0887b5331a4e64449107decd37d32735)

Edit:
findutils upstream regularly bumps their gnulib gitmodule (see https://cgit.git.savannah.gnu.org/cgit/findutils.git/log/gnulib), so this can be dropped when the next findutils release is made. It just needs this manual backporting for now.
