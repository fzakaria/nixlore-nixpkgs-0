From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "python3Packages.python-jsonrpc-server: drop"
Date: Fri, 14 Nov 2025 06:52:17 +0000
Message-ID: <461423.r3463091141@nixpkgs.nixlore.dev>
In-Reply-To: <461423@nixpkgs.nixlore.dev>
References: <461423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461423#pullrequestreview-3463091141
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm afraid this package appears to be unmaintained upstream. Given the technical issues with maintaining this in-tree, it seems best to add this to the NUR or your own personal flake.

Closing per [the documentation](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), as there are better-maintained alternatives in-tree:

> Is the software actively maintained upstream? Especially packages that are security-critical, rely on fast-moving dependencies, or affect data integrity should see regular maintenance.
