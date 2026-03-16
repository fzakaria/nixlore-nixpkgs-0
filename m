From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix_required_mounts.py::symlink_parents returns non-existent paths
Date: Mon, 16 Mar 2026 16:51:57 +0000
Message-ID: <497824.c4069128472@nixpkgs.nixlore.dev>
In-Reply-To: <497824@nixpkgs.nixlore.dev>
References: <497824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497824#issuecomment-4069128472
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, `resolve` will recurse and skip intermediate leaves. Hmm give me a sec

Good point, did not think about this.

https://github.com/tfc/nixpkgs/commit/ba2cb1f6f6825faef11f464cf068a423190a61c3 this is a patch that works for me so far.
