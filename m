From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide(java-users): clean callPackage overrides, by-name some
Date: Fri, 19 Sep 2025 19:13:29 +0000
Message-ID: <443954.c3313492302@nixpkgs.nixlore.dev>
In-Reply-To: <443954@nixpkgs.nixlore.dev>
References: <443954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443954#issuecomment-3313492302
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wrt to version-specific argument names for overrides and whether to keep or break override stability, please also consider https://github.com/NixOS/nixpkgs/issues/404946, https://github.com/NixOS/nixpkgs/issues/404946#issuecomment-3224060807 and https://github.com/NixOS/nixpkgs/pull/444420.

I didn't look through every change in this PR, but, personally, I think this is the right direction to take.
