From: "Conni2461" <Conni2461@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_24: 24.4.0 -> 24.4.1
Date: Thu, 17 Jul 2025 16:56:19 +0000
Message-ID: <425602.c3084765132@nixpkgs.nixlore.dev>
In-Reply-To: <425602@nixpkgs.nixlore.dev>
References: <425602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425602#issuecomment-3084765132
X-GitHub-Login: Conni2461
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 425602`
Commit: `d372ee5add1df609963e304e405aa517afbd3a77`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- zipline

  :white_check_mark: 7 packages built:

- corepack_24 (corepack_latest)
- nodejs-slim_24 (nodejs-slim_latest)
- nodejs-slim_24.dev (nodejs-slim_latest.dev)
- nodejs-slim_24.libv8 (nodejs-slim_latest.libv8)
- nodejs_24 (nodejs_latest)
- nodejs_24.dev (nodejs_latest.dev)
- nodejs_24.libv8 (nodejs_latest.libv8)

---

Error logs: `x86_64-linux`

zipline
<pre>Progress: resolved 1026, reused 979, downloaded 0, added 794
Progress: resolved 1026, reused 979, downloaded 0, added 806
Progress: resolved 1026, reused 979, downloaded 0, added 820
Progress: resolved 1026, reused 979, downloaded 0, added 831
Progress: resolved 1026, reused 979, downloaded 0, added 844
Progress: resolved 1026, reused 979, downloaded 0, added 855
Progress: resolved 1026, reused 979, downloaded 0, added 867
Progress: resolved 1026, reused 979, downloaded 0, added 878
Progress: resolved 1026, reused 979, downloaded 0, added 890
Progress: resolved 1026, reused 979, downloaded 0, added 897
Progress: resolved 1026, reused 979, downloaded 0, added 908
Progress: resolved 1026, reused 979, downloaded 0, added 920
Progress: resolved 1026, reused 979, downloaded 0, added 933
Progress: resolved 1026, reused 979, downloaded 0, added 945
Progress: resolved 1026, reused 979, downloaded 0, added 959
Progress: resolved 1026, reused 979, downloaded 0, added 971
Progress: resolved 1026, reused 979, downloaded 0, added 978
Progress: resolved 1026, reused 979, downloaded 0, added 979
 ERR_PNPM_NO_OFFLINE_TARBALL  A package is missing from the store but cannot download it in offline mode. The missing package may be downloaded from https://registry.npmjs.org/fast-xml-parser/-/fast-xml-parser-4.4.1.tgz.
Progress: resolved 1026, reused 979, downloaded 0, added 979</pre>
