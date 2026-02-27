From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Fri, 27 Feb 2026 06:59:49 +0000
Message-ID: <494583.c3971188958@nixpkgs.nixlore.dev>
In-Reply-To: <494583@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#issuecomment-3971188958
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick reminder that *fetchpatch* and *fetchpatch2* do funky processing which isn't always perfect; for instance the PyO3 patch includes an `__init__.py` file which they silently drop, which in turn silently drops the entire directory.…
