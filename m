From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnutar: enable strictDeps, cleanup
Date: Mon, 30 Mar 2026 18:28:23 +0000
Message-ID: <503199.c4157213484@nixpkgs.nixlore.dev>
In-Reply-To: <503199@nixpkgs.nixlore.dev>
References: <503199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503199#issuecomment-4157213484
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I validated that `gnutar` is in the stdenv. The removal from `inherit (prevStage)` just means it gets rebuilt in the final stage rather than pinned, but it's still in the stdenv's `initialPath` via `common-path.nix`.
