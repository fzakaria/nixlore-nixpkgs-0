From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fermyon-spin: 3.0.0 -> 3.5.0
Date: Fri, 31 Oct 2025 12:25:38 +0000
Message-ID: <443625.rc2481246208@nixpkgs.nixlore.dev>
In-Reply-To: <443625.patch.388f15513eeb@nixpkgs.nixlore.dev>
References: <443625@nixpkgs.nixlore.dev> <443625.patch.388f15513eeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443625#discussion_r2481246208
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fermyon-spin/package.nix b/pkgs/by-name/fe/fermyon-spin/package.nix

optional, because technically out of scope:

Let's create `meta.platforms` from `packageHashes`, so that we can avoid hitting the `throw` and get a "unsupported" error instead.
