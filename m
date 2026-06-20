From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lnkparse: init at 1.6.0
Date: Sat, 20 Jun 2026 16:53:44 +0000
Message-ID: <533423.rc3447037686@nixpkgs.nixlore.dev>
In-Reply-To: <533423.patch.14c5e09a5865@nixpkgs.nixlore.dev>
References: <533423@nixpkgs.nixlore.dev> <533423.patch.14c5e09a5865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533423#discussion_r3447037686
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ln/lnkparse/package.nix b/pkgs/by-name/ln/lnkparse/package.nix

This is just duplicating a bunch of logic. You can just use `toPythonApplication` without needing to duplicate the whole derivation
