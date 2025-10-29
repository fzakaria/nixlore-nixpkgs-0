From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdePackages.libquotient: 0.9.1 -> 0.9.5; fix use by library consumers
Date: Wed, 29 Oct 2025 17:08:27 +0000
Message-ID: <455083.rc2474293732@nixpkgs.nixlore.dev>
In-Reply-To: <455083.patch.9b6d78b4d933@nixpkgs.nixlore.dev>
References: <455083@nixpkgs.nixlore.dev> <455083.patch.9b6d78b4d933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455083#discussion_r2474293732
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libquotient/default.nix b/pkgs/development/libraries/libquotient/default.nix

Setting `Quotient_ENABLE_E2EE` is no longer necessary.
