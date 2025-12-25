From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srcOnly: override output{Dev,Bin,...}. fixes #308050
Date: Thu, 25 Dec 2025 01:30:10 +0000
Message-ID: <473936.c3690695224@nixpkgs.nixlore.dev>
In-Reply-To: <473936@nixpkgs.nixlore.dev>
References: <473936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473936#issuecomment-3690695224
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re-ran `nix-build --expr 'let pkgs = import ./. {}; in pkgs.srcOnly pkgs.gtk2'` and `nix-build --attr tests.srcOnly` after the rebase, still works.
