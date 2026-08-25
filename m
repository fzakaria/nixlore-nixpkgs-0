From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacs: bump default version to latest stable release 31.1
Date: Tue, 25 Aug 2026 23:02:02 +0000
Message-ID: <556299.c5418063068@nixpkgs.nixlore.dev>
In-Reply-To: <556299@nixpkgs.nixlore.dev>
References: <556299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556299#issuecomment-5418063068
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked failed packages of a [nixpkgs-review x86_64-linux report][1] and opened #556557 for notmuch.  `lbdb`, `pycflow2dot`, `python313Packages.pycflow2dot` and `vpp` are already broken without this PR so we can ignore them.  Other failed packages depend on notmuch and I have verified that they build fine after notmuch is fixed.

[1]: https://github.com/panchoh/niriga/actions/runs/32816039529/job/97768065289#step:3:384
