From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luci-go: 0-unstable-2024-10-31 -> 0-unstable-2025-08-26
Date: Wed, 27 Aug 2025 06:32:47 +0000
Message-ID: <437389.c3226933247@nixpkgs.nixlore.dev>
In-Reply-To: <437389@nixpkgs.nixlore.dev>
References: <437389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437389#issuecomment-3226933247
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/pull/437082#issuecomment-3226920887. I think it makes more sense to drop the package, if it's only intended to be used as a dependency, but no other package depends on it. It could be re-introduced together with the first package using it.
