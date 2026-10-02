From: "abdurrahman-nexthop" <abdurrahman-nexthop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dts-lsp: fix cargoHash
Date: Fri, 02 Oct 2026 23:18:18 +0000
Message-ID: <569613.c5962978326@nixpkgs.nixlore.dev>
In-Reply-To: <569613@nixpkgs.nixlore.dev>
References: <569613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569613#issuecomment-5962978326
X-GitHub-Login: abdurrahman-nexthop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing: this was my mistake. `dts-lsp` 0.1.7 builds fine on master as-is; the existing cargoHash is correct.

My build failure came from a local overlay that overrode `src` to a fork branched from 0.1.5 without re-vendoring, which produces the same "Cargo.lock is not the same" error. The hash I proposed here was also derived incorrectly. Sorry for the noise.
