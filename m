From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] glabels-qt: 0-unstable-2025-12-03 -> 3.99-unstable-2026-05-24 (and add qrencode)
Date: Thu, 10 Sep 2026 13:39:53 +0000
Message-ID: <555360.rc3979661883@nixpkgs.nixlore.dev>
In-Reply-To: <555360.patch.cc8c3f1522e3@nixpkgs.nixlore.dev>
References: <555360@nixpkgs.nixlore.dev> <555360.patch.cc8c3f1522e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555360#discussion_r3979661883
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glabels-qt/package.nix b/pkgs/by-name/gl/glabels-qt/package.nix

the ``glabels-qt: Add qrencode as buildInput to enable QR code generation`` commit does nothing as the dep is not added to buildInputs.
