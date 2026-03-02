From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3.pkgs.autodocsumm: mark as broken (conditionally)
Date: Mon, 02 Mar 2026 08:22:12 +0000
Message-ID: <495609.rc2871104449@nixpkgs.nixlore.dev>
In-Reply-To: <495609.patch.68f1afdb4d8a@nixpkgs.nixlore.dev>
References: <495609@nixpkgs.nixlore.dev> <495609.patch.68f1afdb4d8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495609#discussion_r2871104449
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beets/default.nix b/pkgs/development/python-modules/beets/default.nix

Rather than removing the docs, how about adding a `withDocs` and switch it to `false` until the sphinx dependency is repaired?
