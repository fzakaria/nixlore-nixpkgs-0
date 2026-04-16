From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc: relax native requirement with 'canExecute'
Date: Thu, 16 Apr 2026 10:59:37 +0000
Message-ID: <508737.c4259483320@nixpkgs.nixlore.dev>
In-Reply-To: <508737@nixpkgs.nixlore.dev>
References: <508737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508737#issuecomment-4259483320
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we expect `pkgsStatic.ghc` to work the same on Darwin? If so, should it block this PR?
> 
> EDIT: forgot to mention 'Darwin'

Personally, I wouldn't expect much of static working on darwin in general, so I think it should not block this PR.
