From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vgm2x: Pin to old C standard
Date: Wed, 15 Apr 2026 14:14:19 +0000
Message-ID: <510311.c4252804922@nixpkgs.nixlore.dev>
In-Reply-To: <510311@nixpkgs.nixlore.dev>
References: <510311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510311#issuecomment-4252804922
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 510311`
Commit: [`afa88a05b3bb2db11f4a47ea021f6464fbbcbe02`](https://github.com/NixOS/nixpkgs/commit/afa88a05b3bb2db11f4a47ea021f6464fbbcbe02) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/afa88a05b3bb2db11f4a47ea021f6464fbbcbe02..pull/510311/head))
Merge: [`f18245483f103efe9bef4089d516a6755f9e2241`](https://github.com/NixOS/nixpkgs/commit/f18245483f103efe9bef4089d516a6755f9e2241)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/24459324279

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vgm2x

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vgm2x

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- vgm2x

---

Error logs: `aarch64-darwin`

vgm2x
<pre>vgm2x.c:288:22: error: use of undeclared identifier &#x27;PATH_MAX&#x27;
  288 |                 char writable_path[PATH_MAX];
      |                                    ^~~~~~~~
vgm2x.c:304:56: warning: format specifies type &#x27;unsigned long&#x27; but the argument has type &#x27;zip_uint64_t&#x27; (aka &#x27;unsigned long long&#x27;) [-Wformat]
  304 |                                         fprintf(stderr, &quot;Could not allocate %lu bytes\n&quot;, st.size);
      |                                                                             ~~~           ^~~~~~~
      |                                                                             %llu
vgm2x.c:314:61: warning: format specifies type &#x27;unsigned long&#x27; but the argument has type &#x27;zip_uint64_t&#x27; (aka &#x27;unsigned long long&#x27;) [-Wformat]
  314 |                                         fprintf(stderr, &quot;Could not read %lu bytes from zip\n&quot;, st.size);
      |                                                                         ~~~                    ^~~~~~~
      |                                                                         %llu
vgm2x.c:329:15: error: use of undeclared identifier &#x27;PATH_MAX&#x27;
  329 |                                 char base[PATH_MAX];
      |                                           ^~~~~~~~
vgm2x.c:353:13: error: use of undeclared identifier &#x27;PATH_MAX&#x27;
  353 |                 char base[PATH_MAX];
      |                           ^~~~~~~~
2 warnings and 5 errors generated.
make: *** [Makefile:22: vgm2x.o] Error 1
make: *** Waiting for unfinished jobs....</pre>
