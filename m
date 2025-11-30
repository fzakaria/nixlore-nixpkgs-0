From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: add darcs+pijul to the nix-prefetch-* list
Date: Sun, 30 Nov 2025 21:16:10 +0000
Message-ID: <466663.patch.4f698059ee5c@nixpkgs.nixlore.dev>
In-Reply-To: <466663@nixpkgs.nixlore.dev>
References: <466663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466663/commits/4f698059ee5c509d78fc1c59c6b4c39704325219
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/build-helpers/fetchers.chapter.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
index 188c1c5417a9..f16e03af69bd 100644
--- a/doc/build-helpers/fetchers.chapter.md
+++ b/doc/build-helpers/fetchers.chapter.md
@@ -120,6 +120,8 @@ Unless you understand how the fetcher you're using calculates the hash from the
    - `cvs`
    - `bzr`
    - `svn`
+   - `darcs`
+   - `pijul`
 
    The hash is printed to stdout.
 
