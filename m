From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] helix: build tree-sitter grammars from source
Date: Fri, 06 Feb 2026 13:23:18 +0000
Message-ID: <452275.rc2774139915@nixpkgs.nixlore.dev>
In-Reply-To: <452275.rc2772737230@nixpkgs.nixlore.dev>
References: <452275@nixpkgs.nixlore.dev> <452275.rc2772737230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452275#discussion_r2774139915
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ev/evil-helix/package.nix b/pkgs/by-name/ev/evil-helix/package.nix

Yeah makes sense, implemented.
Even if honestly perhaps it would also make sense to use the exact versions specified upstream in the `evil-helix` repository, however my changes in this PR don't change the current behavior (i.e. copying the grammars bundle from the helix package).
Frankly I don't use `evil-helix` and I edited it here only because someone mentioned it in this PR (IIRC, not sure).
