From: "lierdakil" <lierdakil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: deprecate legacy runtime directory
Date: Sun, 14 Dec 2025 22:52:37 +0000
Message-ID: <457055.rc2617569191@nixpkgs.nixlore.dev>
In-Reply-To: <457055.patch.d3e080f5ac42@nixpkgs.nixlore.dev>
References: <457055@nixpkgs.nixlore.dev> <457055.patch.d3e080f5ac42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457055#discussion_r2617569191
X-GitHub-Login: lierdakil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/anubis.nix b/nixos/modules/services/networking/anubis.nix

This is just a drivetru comment, please treat it as no more than such. But FWIW, the `anubis-` prefix here seems rather redundant, given that it has to be under `/run/anubis/` anyway, leading to `/run/anubis/anubis-foo` structure when `/run/anubis/foo` would've been sufficient and arguably more straightforward.
