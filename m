From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic: fix in combination with __structuredAttrs
Date: Thu, 07 Aug 2025 17:26:53 +0000
Message-ID: <428430.c3165120437@nixpkgs.nixlore.dev>
In-Reply-To: <428430@nixpkgs.nixlore.dev>
References: <428430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428430#issuecomment-3165120437
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect leads me here: This broke `pkgsStatic.libpq`.

According to https://github.com/NixOS/nixpkgs/issues/429535 it also broke `pkgsStatic.postgresql`.

It would have been great to mention this PR in the structuredAttrs tracking issue #205690.
