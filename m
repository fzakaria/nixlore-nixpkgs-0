From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] luarenamer: init at 5.10.1; shoko: add plugin test
Date: Wed, 14 Jan 2026 22:19:58 +0000
Message-ID: <480095.rc2692267523@nixpkgs.nixlore.dev>
In-Reply-To: <480095.rc2691413126@nixpkgs.nixlore.dev>
References: <480095@nixpkgs.nixlore.dev> <480095.rc2691413126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480095#discussion_r2692267523
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luarenamer/package.nix b/pkgs/by-name/lu/luarenamer/package.nix
> @@ -0,0 +1,47 @@
> +# SPDX-FileCopyrightText: 2025 Hana Kretzer <hanakretzer@gmail.com>
> +#
> +# SPDX-License-Identifier: MIT

It may be common in other repos, but not in nixpkgs. We also have `meta.license`, or this license is for the Nix derivation?
