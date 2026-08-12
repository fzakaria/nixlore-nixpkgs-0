From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yosys: refactor
Date: Wed, 12 Aug 2026 17:49:24 +0000
Message-ID: <551816.c5270444737@nixpkgs.nixlore.dev>
In-Reply-To: <551816@nixpkgs.nixlore.dev>
References: <551816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551816#issuecomment-5270444737
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage all three addressed:

- \`fetchSubmodules\`/\`hash\` reordered.
- \`__structuredAttrs = true\` + \`strictDeps = true\` added.
- \`postPatch\` split into two concatenated \`''\` strings, keeping the "skip plugin tests" comment out of the embedded shell script text.

Verified: 121/121 tests passed.
