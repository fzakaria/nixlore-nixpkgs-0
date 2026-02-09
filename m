From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abc-verifier, yosys, openroad: use external abc-verifier
Date: Mon, 09 Feb 2026 21:54:23 +0000
Message-ID: <487363.c3874068492@nixpkgs.nixlore.dev>
In-Reply-To: <487363@nixpkgs.nixlore.dev>
References: <487363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487363#issuecomment-3874068492
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Last I checked in the 0.4x days external ABC did not work properly for Amaranth. Is there a reason to expect it is better? Is the additional copy a huge burden for nixpkgs?

As you can see amaranth builds fine in this branch. nix-review also runs all *tests* of reverse dependencies. So if you have any problems running amaranth from this tree please report.
