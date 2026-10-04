From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cosmic: system76-scheduler pulls Clang/LLVM into system closure
Date: Sun, 04 Oct 2026 10:11:17 +0000
Message-ID: <565333.c5978891657@nixpkgs.nixlore.dev>
In-Reply-To: <565333@nixpkgs.nixlore.dev>
References: <565333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/565333#issuecomment-5978891657
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fwiw, bcc no longer pulls in all of llvm since https://github.com/NixOS/nixpkgs/pull/562660 (not sure if it's goingto stay that way or not in the long run)

If that were to change, note there already is a BPF "native" execsnoop alternative program in the bcc repo libbpf-tools directory, but it's not yet packaged in nixpkgs (WIP here: https://github.com/NixOS/nixpkgs/pull/488231/ )
