From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/nixpkgs-vet: try to fix race
Date: Sat, 18 Oct 2025 12:37:08 +0000
Message-ID: <453191.c3418402625@nixpkgs.nixlore.dev>
In-Reply-To: <453191@nixpkgs.nixlore.dev>
References: <453191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453191#issuecomment-3418402625
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to observe the same error once locally for `ci/parse` in #453214. This calls multiple `nix-instantiate`, too. I'm a bit more confident that this should fix it, now.
