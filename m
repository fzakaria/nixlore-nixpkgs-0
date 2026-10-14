From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zotero: fix build by reviving Firefox 140
Date: Wed, 14 Oct 2026 19:55:29 +0000
Message-ID: <569006.c6177076893@nixpkgs.nixlore.dev>
In-Reply-To: <569006@nixpkgs.nixlore.dev>
References: <569006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569006#issuecomment-6177076893
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I still think this PR is a better solution than https://github.com/NixOS/nixpkgs/pull/572466. Can you add meta.knownVulnerabilities to Firefox 140 and include it in permittedInsecurePackages?

@connor-grady I also prefer this PR (as long as Hydra builds Firefox for us). I did the noted changes (please check if the entry in `permittedInsecurePackages` is correct this way, it is the string nix outputs to warn about known vulnerabilities).

I start rebuilds right away, but because the changes are in meta attributes I don't expect any change in build results.
