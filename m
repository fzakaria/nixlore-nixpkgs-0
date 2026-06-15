From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsChecked, pkgsParallel, pkgsStrict, pkgsStructured: init
Date: Mon, 15 Jun 2026 13:55:31 +0000
Message-ID: <531835.c4708657146@nixpkgs.nixlore.dev>
In-Reply-To: <531835@nixpkgs.nixlore.dev>
References: <531835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531835#issuecomment-4708657146
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we plan on using this in-tree, or is it just for consumers? These kinds of variants of `pkgs` are bad for performance, since it requires an entire separate instance of nixpkgs and the stdenv (same reason crosscomp is expensive).
