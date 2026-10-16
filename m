From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: move the haskell specific logic into haskell
Date: Fri, 16 Oct 2026 07:08:32 +0000
Message-ID: <471148.c6210100324@nixpkgs.nixlore.dev>
In-Reply-To: <471148@nixpkgs.nixlore.dev>
References: <471148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471148#issuecomment-6210100324
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still missing motivation: *Why* do we need to move things out of the release file? These packages should only be built by hydra, but not be available in the package set like this - so the natural place seems to be the release file. What's wrong with that?
