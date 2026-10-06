From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc: add passthru.tests.withCheck derivation for glibc tests
Date: Tue, 06 Oct 2026 15:47:13 +0000
Message-ID: <565558.rc4197433531@nixpkgs.nixlore.dev>
In-Reply-To: <565558.patch.64a972151ba0@nixpkgs.nixlore.dev>
References: <565558@nixpkgs.nixlore.dev> <565558.patch.64a972151ba0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565558#discussion_r4197433531
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/default.nix b/pkgs/development/libraries/glibc/default.nix

I assume it checks for a fixed size?
If so, this might be the one thing we can't solve via a .patch files since I don't think store-paths have a stable size here (think of e.g. a glibc upgrade from `2.42-1` to `2.42-10`).
