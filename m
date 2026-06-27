From: "ninelore" <ninelore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: fixes systemd-boot assertion issue introduced by #535309
Date: Sat, 27 Jun 2026 10:49:24 +0000
Message-ID: <535825.c4816900187@nixpkgs.nixlore.dev>
In-Reply-To: <535825@nixpkgs.nixlore.dev>
References: <535825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535825#issuecomment-4816900187
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

autodetecting should happen for all kernels imo because that way all assertions treewide will work correctly if a user changes config via `structuredExtraConfig` in `boot.kernelPatches` or `pkgs.linux_*.override`
