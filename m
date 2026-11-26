From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] doc/fetchers: mention nix-prefetch-docker separately
Date: Thu, 26 Nov 2026 19:55:34 +0000
Message-ID: <593800.patch.56f75000c314@nixpkgs.nixlore.dev>
In-Reply-To: <593800@nixpkgs.nixlore.dev>
References: <593800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593800/commits/56f75000c314dd72844acaa6cac51f49cf82ed0f
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi (GPT-6.2 Sol)
---
 doc/build-helpers/fetchers.chapter.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
index 378c71bf168e..ec6e0c7da906 100644
--- a/doc/build-helpers/fetchers.chapter.md
+++ b/doc/build-helpers/fetchers.chapter.md
@@ -126,6 +126,8 @@ Unless you understand how the fetcher you're using calculates the hash from the
 
    The hash is printed to stdout.
 
+   For a container image, run `nix-prefetch-docker <image-name> [<tag-or-digest>]` instead of passing a source URL.
+
 3. Prefetch by package source (with `nix-prefetch-url '<nixpkgs>' -A <package>.src`, where `<package>` is package attribute name).
    The hash is printed to stdout.
 
