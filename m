From: "phiadaarr" <phiadaarr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nanobind: 2.9.2 -> 2.10.1
Date: Thu, 11 Dec 2025 14:57:42 +0000
Message-ID: <469291.c3642328158@nixpkgs.nixlore.dev>
In-Reply-To: <469291@nixpkgs.nixlore.dev>
References: <469291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469291#issuecomment-3642328158
X-GitHub-Login: phiadaarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that `proxsuite` fails to build after the nanobind update and succeeds to build on master. `mim-solvers` and `qpsolvers` are dependencies thereof and I hope that they build again as soon as `proxsuite` is fixed. I will look into the problem with `proxsuite`.
