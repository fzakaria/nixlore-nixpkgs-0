From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magic-vlsi: fix build failure with -D_FORTIFY_SOURCE
Date: Fri, 23 Jan 2026 15:41:31 +0000
Message-ID: <483019.rc2721751958@nixpkgs.nixlore.dev>
In-Reply-To: <483019.patch.de7ff2e81eb0@nixpkgs.nixlore.dev>
References: <483019@nixpkgs.nixlore.dev> <483019.patch.de7ff2e81eb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483019#discussion_r2721751958
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magic-vlsi/package.nix b/pkgs/by-name/ma/magic-vlsi/package.nix

Nit: upgrading to `finalAttrs` pattern could also be done in a separate commit.
