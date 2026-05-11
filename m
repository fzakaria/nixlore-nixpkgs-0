From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpantom-lsp: init at 0.7.0
Date: Mon, 11 May 2026 23:10:20 +0000
Message-ID: <504192.rc3222700469@nixpkgs.nixlore.dev>
In-Reply-To: <504192.patch.0b46bb1b0a91@nixpkgs.nixlore.dev>
References: <504192@nixpkgs.nixlore.dev> <504192.patch.0b46bb1b0a91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504192#discussion_r3222700469
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/phpantom-lsp/package.nix b/pkgs/by-name/ph/phpantom-lsp/package.nix

Upon further inspection, [`buildRustPackage` already handles `meta.platforms`](https://github.com/NixOS/nixpkgs/blob/d633f6fe221c6bdd69f715f59a26138499f4e18d/pkgs/build-support/rust/build-rust-package/default.nix#L180). I don't see any reason to further restrict the available platforms, right? So I'd just remove this field.
