From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Solidation and consensus about `BuildNimSBOM` builder.
Date: Wed, 11 Mar 2026 13:13:58 +0000
Message-ID: <498870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498870
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there I was discussing this in the matrix channel that we created (which unfortunately doesn't have an alias to) [here](https://matrix.to/#/#nimnixpkgs:matrix.org). I was discussing about replacing our `buildNimSBOM` builder to something that is more global. I just want to reach a global consensus first and consolidation as to if we should replace it, integrate it to `buildNimPackage` or remove it.

My thoughts are to in the nim builder like `lockFile` which accepts a `lock.json` and we could just create a fetcher or a helper that converts it to a lock.json from a SBOM. I would like some consolidation and consensus first, before I go ahead and do this in the next refactor which is modernizing nim and the ecosystem.

CC @NixOS/nim

---
GitHub: https://github.com/NixOS/nixpkgs/issues/498870
