From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writeHaskell: allow providing function for libraries
Date: Wed, 13 May 2026 07:03:08 +0000
Message-ID: <516955.c4438235028@nixpkgs.nixlore.dev>
In-Reply-To: <516955@nixpkgs.nixlore.dev>
References: <516955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516955#issuecomment-4438235028
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way I understand `toFunction` is that it is *not* a breaking change, because it will support both the old style and the new way of passing a function.
