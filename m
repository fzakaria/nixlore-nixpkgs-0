From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] doc/fetchers: list nix-prefetch-fossil
Date: Thu, 26 Nov 2026 19:55:33 +0000
Message-ID: <593800.patch.0ed911b3306d@nixpkgs.nixlore.dev>
In-Reply-To: <593800@nixpkgs.nixlore.dev>
References: <593800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593800/commits/0ed911b3306da716f95f4b2eed84f5870b62cbb4
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi (GPT-6.2 Sol)
---
 doc/build-helpers/fetchers.chapter.md | 1 +
 1 file changed, 1 insertion(+)

diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
index d049539339d2..378c71bf168e 100644
--- a/doc/build-helpers/fetchers.chapter.md
+++ b/doc/build-helpers/fetchers.chapter.md
@@ -121,6 +121,7 @@ Unless you understand how the fetcher you're using calculates the hash from the
    - `bzr`
    - `svn`
    - `darcs`
+   - `fossil`
    - `pijul`
 
    The hash is printed to stdout.
