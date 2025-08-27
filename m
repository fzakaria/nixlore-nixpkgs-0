From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell{,Packages}: use recurseIntoAttrs
Date: Wed, 27 Aug 2025 12:35:27 +0000
Message-ID: <437195.c3228031128@nixpkgs.nixlore.dev>
In-Reply-To: <437195@nixpkgs.nixlore.dev>
References: <437195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437195#issuecomment-3228031128
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, so the intent is simplification, making it easier to reason about both search and hydra builds: If an attrset is recursed into, it will show up on both. That's putting this information in a single place and not spread across multiple.

This PR is working towards that goal (part of a bigger effort to make packages-config.nix smaller).
