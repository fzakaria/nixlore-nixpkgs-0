From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Reapply "splice.nix: make pkgs splicedPackages"
Date: Tue, 28 Oct 2025 20:56:37 +0000
Message-ID: <456138.c3458450531@nixpkgs.nixlore.dev>
In-Reply-To: <456138@nixpkgs.nixlore.dev>
References: <456138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456138#issuecomment-3458450531
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mmseqs2 was fixed in #456530. This rebuild should disappear now and I consider the current state ready for review / ready to go, as a first step.

Once this is merged, I will open two follow up PRs with the changes I backed out - but these will be draft for now, because they still hit infinite recursion in some places, and I will probably need help with these.
