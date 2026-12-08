From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] corepack: 0.36.0 -> 0.37.0
Date: Tue, 08 Dec 2026 11:05:21 +0000
Message-ID: <599183.c7514909259@nixpkgs.nixlore.dev>
In-Reply-To: <599183@nixpkgs.nixlore.dev>
References: <599183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599183#issuecomment-7514909259
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 599183`
Commit: `1a38c8c1113365c3bb35705cf4b8eeef6c009861`

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- corepack

---

corepack
<pre>        ok 4 - does not produce a double slash when COREPACK_NPM_REGISTRY has a trailing slash # time=0.14ms
        ok 5 - adds authorization header with bearer token if COREPACK_NPM_TOKEN is set # time=2.94ms
        ok 6 - does not add authorization header if COREPACK_NPM_TOKEN is an empty string # time=2.11ms
        ok 7 - only adds authorization header with bearer token if COREPACK_NPM_TOKEN and COREPACK_NPM_USERNAME are set # time=0.63ms
        ok 8 - adds authorization header with basic auth if COREPACK_NPM_USERNAME and COREPACK_NPM_PASSWORD are set # time=0.24ms
        ok 9 - does not add authorization header if COREPACK_NPM_USERNAME is set and COREPACK_NPM_PASSWORD is not. # time=0.43ms
    }
    ok 2 - npm registry utils verifySignature # time=81.77ms {
        1..3
        ok 1 - verifies using the version endpoint&#x27;s signatures without a fallback fetch # time=67.48ms
        ok 2 - falls back to the package-root endpoint when signatures are missing on the version endpoint # time=13.72ms
        ok 3 - throws when signatures are missing on both the version and package-root endpoints # time=0.47ms
    }
    ok 3 - fetchLatestStableVersion # time=17.45ms {
        1..2
        ok 1 - raises an error pointing at the real env vars when integrity verification fails # time=16.98ms
        ok 2 - skips signature verification and returns when COREPACK_INTEGRITY_KEYS=0 # time=0.42ms
    }
}
</pre>
