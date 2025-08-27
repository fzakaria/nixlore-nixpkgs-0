From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstd: set meta.pkgConfigModules
Date: Wed, 27 Aug 2025 11:05:50 +0000
Message-ID: <436445.c3227763120@nixpkgs.nixlore.dev>
In-Reply-To: <436445@nixpkgs.nixlore.dev>
References: <436445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436445#issuecomment-3227763120
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've chosen to use zstd from the pkgs fix point for the pkg-config test instead of using finalAttrs.finalPackage because this is effectively also done for all the other tests (they test bindings from the pkgs fix point which get their zstd from the pkgs fix point).

These tests serve different roles. The reverse dependencies test the package set, whereas this should be a test for an intrinsic property of the package. If we can include overrides in the test, we should make it coherent like that.

I'll merge this to unblock you, but this isn't quite right yet.
