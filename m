From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smithy-cli: init at version 1.68.0
Date: Wed, 04 Mar 2026 02:13:08 +0000
Message-ID: <496404.rc2881427402@nixpkgs.nixlore.dev>
In-Reply-To: <496404.patch.cfe0627fabce@nixpkgs.nixlore.dev>
References: <496404@nixpkgs.nixlore.dev> <496404.patch.cfe0627fabce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496404#discussion_r2881427402
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smithy-cli/package.nix b/pkgs/by-name/sm/smithy-cli/package.nix

Nit: `makeWrapper ${lib.meta.getExe jre} $out/bin/smithy`

We probably want to use `jre` instead of `jdk17` for the final binary.
