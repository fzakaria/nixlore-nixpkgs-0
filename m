From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stackage LTS 24.15: One of your hackage packages fails to build!
Date: Thu, 23 Oct 2025 10:35:42 +0000
Message-ID: <453312.c3436226489@nixpkgs.nixlore.dev>
In-Reply-To: <453312@nixpkgs.nixlore.dev>
References: <453312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453312#issuecomment-3436226489
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> proto3-suite and proto3-wire are frequently updated in git but rarely in hackage - neither has been released in over a year. Do we have a better way of dealing with that than renewing a `overrideSrc` on potentially both every time proto3-suite breaks?

Maybe work with upstream to have them automate their hackage releases?
