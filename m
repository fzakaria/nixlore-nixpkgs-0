From: "eureka-cpu" <eureka-cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.cmdliner: 1.1.0 -> 2.1.0
Date: Tue, 27 Jan 2026 21:45:09 +0000
Message-ID: <484414.c3807692060@nixpkgs.nixlore.dev>
In-Reply-To: <484414@nixpkgs.nixlore.dev>
References: <484414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484414#issuecomment-3807692060
X-GitHub-Login: eureka-cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is likely that, while `ocamlformat_0_28_1` still builds, the other 12 versions from `ocamlformat_0_19_0` to `ocamlformat_0_27_0` are all broken by this PR.

So, it looks like actually many of the ocamlformat packages were broken prior to this PR... https://mynixos.com/nixpkgs/package/ocamlPackages.ocamlformat_0_19_0
https://mynixos.com/nixpkgs/package/ocamlPackages_latest.ocamlformat_0_27_0

Some are borked, and some are not -- depending on where you call them from I guess...
