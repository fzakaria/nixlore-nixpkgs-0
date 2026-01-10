From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 24.25 -> LTS 24.26
Date: Sat, 10 Jan 2026 16:12:16 +0000
Message-ID: <475278.c3733124801@nixpkgs.nixlore.dev>
In-Reply-To: <475278@nixpkgs.nixlore.dev>
References: <475278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475278#issuecomment-3733124801
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Remaining failures that are not regressions:

I marked all as broken, except `bindings-gpgme`, `gi-ostree` and those mentioned in #478368, because these will (have to) be fixed anyway. If anyone is interested in fixing any of the others, they can unbreak them again.
