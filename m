From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchipfs: enable strictDeps, enable structuredAttrs
Date: Wed, 19 Aug 2026 19:46:04 +0000
Message-ID: <552759.rc3816203060@nixpkgs.nixlore.dev>
In-Reply-To: <552759.patch.b7d855262250@nixpkgs.nixlore.dev>
References: <552759@nixpkgs.nixlore.dev> <552759.patch.b7d855262250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552759#discussion_r3816203060
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchipfs/default.nix b/pkgs/build-support/fetchipfs/default.nix

These sound like they could be broken by `__structuredAttrs`
