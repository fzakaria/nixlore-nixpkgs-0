From: "Gordon01" <Gordon01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doublecmd: add aarch64-darwin build and bump version
Date: Fri, 06 Nov 2026 18:45:29 +0000
Message-ID: <582683.c6692665946@nixpkgs.nixlore.dev>
In-Reply-To: <582683@nixpkgs.nixlore.dev>
References: <582683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582683#issuecomment-6692665946
X-GitHub-Login: Gordon01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c any chance you can look into this?)

It's a follow-up to https://github.com/NixOS/nixpkgs/pull/577231.

I'm looking on how to simplify `$SDKROOT` propagation. But I can't find a simple way to make it more generic. Therefore here I went to the same pattern as approached in 577231.
