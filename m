From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: cleanup already upstreamed patches
Date: Sun, 12 Apr 2026 00:47:40 +0000
Message-ID: <508420.r4094387385@nixpkgs.nixlore.dev>
In-Reply-To: <508420@nixpkgs.nixlore.dev>
References: <508420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508420#pullrequestreview-4094387385
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, doing a build.

## Dropped Patches and Upstream Commits

PR #507974 bumped OpenSSL to **3.5.6** and **3.6.2**, which include all three patches:

| Patch | Upstream Commit(s) | Included In |
|-------|-------------------|-------------|
| **PPC localentry** (`openssl-aes-gcm-ppc-remove-localentry-directive.patch`) | [`40735fea9397`](https://github.com/openssl/openssl/commit/40735fea9397) (3.5), [`7936b4c415ae`](https://github.com/openssl/openssl/commit/7936b4c415ae) (3.6) — [PR #29827](https://github.com/openssl/openssl/pull/29827) | 3.5.6, 3.6.2 |
| **MinGW NETRESET** (`mingw-define-netreset.patch`) | [`a7b47bda7246`](https://github.com/openssl/openssl/commit/a7b47bda7246) (3.6) — [PR #29826](https://github.com/openssl/openssl/pull/29826) | 3.6.2 |
| **Cygwin skip-dllmain-detach** (`openssl-3.0.18-skip-dllmain-detach.patch`) | [`ebd4371fc542`](https://github.com/openssl/openssl/commit/ebd4371fc542) (3.5), [`87ef78b28b03`](https://github.com/openssl/openssl/commit/87ef78b28b03) (3.6) — [PR #29321](https://github.com/openssl/openssl/pull/29321) | 3.5.6, 3.6.2 |

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
