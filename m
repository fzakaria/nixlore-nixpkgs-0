From: "kanywst" <kanywst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] y509: init at 1.15.0
Date: Fri, 04 Sep 2026 13:54:44 +0000
Message-ID: <559182.c5541457998@nixpkgs.nixlore.dev>
In-Reply-To: <559182@nixpkgs.nixlore.dev>
References: <559182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559182#issuecomment-5541457998
X-GitHub-Login: kanywst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review. All three are addressed: dropped `-w`, added `__structuredAttrs = true;`, and added myself as maintainer. Rebased into two commits, and `nix-build` still passes on aarch64-darwin.
