From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findutils: Fix gnulib test failure on ppc64
Date: Sat, 03 Jan 2026 15:21:28 +0000
Message-ID: <476260.c3707128142@nixpkgs.nixlore.dev>
In-Reply-To: <476260@nixpkgs.nixlore.dev>
References: <476260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476260#issuecomment-3707128142
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> findutils upstream regularly bumps their gnulib gitmodule (see https://cgit.git.savannah.gnu.org/cgit/findutils.git/log/gnulib), so this can be dropped when the next findutils release is made. It just needs this manual backporting for now.

That's what I was looking for, thanks for confirming :)
