From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bubblewrap: add dev output to fix static build
Date: Sun, 17 Aug 2025 10:06:45 +0000
Message-ID: <433640.c3194282931@nixpkgs.nixlore.dev>
In-Reply-To: <433640@nixpkgs.nixlore.dev>
References: <433640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433640#issuecomment-3194282931
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This reduces the closure size of `pkgs.pkgsStatic.bubblewrap` dramatically.

The PR title says it "fixes" the static build, but this comment indicates that the static build worked before and this is just about a closure size change.

Could you clarify and adjust the commit message / PR title accordingly if that needs change?
