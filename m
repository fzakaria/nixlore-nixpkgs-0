From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] {zig, zls}: add 0.16.0 versions; default to v0.16.0
Date: Fri, 17 Apr 2026 08:40:48 +0000
Message-ID: <509719.c4266566979@nixpkgs.nixlore.dev>
In-Reply-To: <509719@nixpkgs.nixlore.dev>
References: <509719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509719#issuecomment-4266566979
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You need to enable `__structuredAttrs` on `zig_0_16` and `zls_0_16` as they are new packages.

I hope setting for all versions is fine too.

The message telling me to add it to `pkgs/top-level/all-packages.nix` put me off a bit.
I actually tried setting it in `zls/default.nix` and `zig/generic.nix` before but didn't notice I had to commit, not just stage the changes for the local nixpkgs-vet to pick up the changes.
Feeling a bit stupid because it literally told me in the first line of output.

Anyway, hope this does it now. Thank you for mentioning it again!
