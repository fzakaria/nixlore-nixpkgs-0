From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.docling-mcp: 1.3.3 -> 3.2.0
Date: Mon, 21 Sep 2026 05:29:55 +0000
Message-ID: <506426.c5755836389@nixpkgs.nixlore.dev>
In-Reply-To: <506426@nixpkgs.nixlore.dev>
References: <506426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506426#issuecomment-5755836389
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR has mainly been superseded by now.

- `docling-parse`: already at `7.8.1` on master, also converted to the `finalAttrs` override style which is nice
- `docling` has since been split into a `-slim` and the default fat-dependencies build, which is nice as well
- `docling-jobkit` is now at `3.2.0` on master
- `docling-serve` is at `1.29.0` on master
- `scalar-fastapi` is at `1.8.2`, one patch version higher than this PR pins it to

That leaves this PR with two remaining changes that are not upstreamed yet:

- Enable additional tests in `docling-ibm-models`, since they seem to be passing now
- python3Packages.docling-mcp: 1.3.3 -> 1.3.4

In the meantime, docling-mcp also has a 3.2.0 release so it would be consequent to update it accordingly.
