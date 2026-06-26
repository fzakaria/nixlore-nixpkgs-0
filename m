From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden-desktop: 2026.5.0 -> 2026.6.0, migrated to finalAttrs
Date: Fri, 26 Jun 2026 01:02:35 +0000
Message-ID: <535399.rc3478578460@nixpkgs.nixlore.dev>
In-Reply-To: <535399.r4576065195@nixpkgs.nixlore.dev>
References: <535399@nixpkgs.nixlore.dev> <535399.r4576065195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535399#discussion_r3478578460
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-desktop/electron_41.patch b/pkgs/by-name/bi/bitwarden-desktop/electron_41.patch

No, do not vendor the patch, use `fetchpatch2`. Also make a separate commit for it from the update itself, there was already too much going on.
