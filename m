From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] libuv: fix tests on i686
Date: Sat, 10 Oct 2026 05:43:09 +0000
Message-ID: <572013.c6094315055@nixpkgs.nixlore.dev>
In-Reply-To: <572013@nixpkgs.nixlore.dev>
References: <572013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572013#issuecomment-6094315055
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgsi686Linux.libuv` does block multiple packages built on Hydra, e.g. `wine.x86_64-linux`: https://hydra.nixos.org/build/348862875  You can also see the CI labeling this PR with rebuilds.
