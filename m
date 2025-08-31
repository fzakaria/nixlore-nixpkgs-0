From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove packages with ehmry as upstream maintainer
Date: Sun, 31 Aug 2025 14:23:34 +0000
Message-ID: <438880.c3240181214@nixpkgs.nixlore.dev>
In-Reply-To: <438880@nixpkgs.nixlore.dev>
References: <438880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438880#issuecomment-3240181214
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please consider the fact that upstream is the same as the nixpkgs maintainer, and as they are banned from NixOS, then they cannot maintain these packages anymore.

Upstream has nothing to do with. If the maintainer in Nixpkgs is banned, then these packages are unmaintained - but there are a lot more of packages previously maintained by this person, too. These will also be unmaintained now.

Not every unmaintained package is immediately removed from Nixpkgs, there are normally *additional* reasons, like "is unmaintained and fails to build" or "upstream abandoned the project" or so.
