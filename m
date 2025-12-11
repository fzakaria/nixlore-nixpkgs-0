From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler: Apply patches to fix PPC64 ELFv2 support
Date: Thu, 11 Dec 2025 17:18:52 +0000
Message-ID: <462247.c3642938122@nixpkgs.nixlore.dev>
In-Reply-To: <462247@nixpkgs.nixlore.dev>
References: <462247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462247#issuecomment-3642938122
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> CI failure seems caused by #467550. Staging bumped `tls_2_1_12` to `tls_2_1_13` (guessing in #460624), so eval fails:

Fix in https://github.com/NixOS/nixpkgs/pull/469928.
