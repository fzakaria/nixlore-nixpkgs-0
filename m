From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty-themes: split into sub packages, bump
Date: Tue, 11 Nov 2025 11:32:22 +0000
Message-ID: <455085.rc2513895246@nixpkgs.nixlore.dev>
In-Reply-To: <455085.rc2513845299@nixpkgs.nixlore.dev>
References: <455085@nixpkgs.nixlore.dev> <455085.rc2513845299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455085#discussion_r2513895246
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kitty-themes/package.nix b/pkgs/by-name/ki/kitty-themes/package.nix

This would also fail the CI, telling that `package.nix` does not contain a derivation
