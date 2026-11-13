From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verible: 0.0.4148 -> 0.0.4298
Date: Fri, 13 Nov 2026 20:57:57 +0000
Message-ID: <584881.c6864752631@nixpkgs.nixlore.dev>
In-Reply-To: <584881@nixpkgs.nixlore.dev>
References: <584881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584881#issuecomment-6864752631
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 584881`
Commit: `3fe06282e47c234fe078f7e965847de89d161ae0`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- veridian

  ✅ 1 package built:

- verible

---

veridian
<pre>865 |     Ok((s, VersionSpecifier { nodes: (a,) }))
    |            ^^^^^^^^^^^^^^^^ ambiguous name
    |
    = note: ambiguous because of multiple glob imports of a name in the same module
note: `VersionSpecifier` could refer to the struct imported here
   --&gt; /build/veridian-0-unstable-2025-11-30-vendor/source-registry-0/sv-parser-parser-0.8.3/src/lib.rs:46:16
    |
 46 | pub(crate) use sv_parser_syntaxtree::*;
    |                ^^^^^^^^^^^^^^^^^^^^^^^
    = help: consider adding an explicit import of `VersionSpecifier` to disambiguate
note: `VersionSpecifier` could also refer to the enum imported here
   --&gt; /build/veridian-0-unstable-2025-11-30-vendor/source-registry-0/sv-parser-parser-0.8.3/src/lib.rs:7:16
    |
  7 | pub(crate) use utils::*;
    |                ^^^^^^^^
    = help: consider adding an explicit import of `VersionSpecifier` to disambiguate

For more information about this error, try `rustc --explain E0659`.
error: could not compile `sv-parser-parser` (lib) due to 2 previous errors
warning: build failed, waiting for other jobs to finish...</pre>
