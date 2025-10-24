From: "Minijackson" <minijackson@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: add warnings to Jellyfin warning in 25.11 release notes
Date: Fri, 24 Oct 2025 16:27:49 +0000
Message-ID: <455289.patch.b56dc8916f5d@nixpkgs.nixlore.dev>
In-Reply-To: <455289@nixpkgs.nixlore.dev>
References: <455289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455289/commits/b56dc8916f5dc76028488c45e0ac732126139223
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2511.section.md | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index 77bdf0b9bdaf..5aad9fd75b75 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -304,6 +304,9 @@
 - `jellyfin` was updated to `10.11.x`, which includes heavy backend changes.
   Make sure to backup your data and configuration directories
   and read the [Jellyfin 10.11.0 release announcement](https://jellyfin.org/posts/jellyfin-release-10.11.0/).
+  **Important:** make sure you're running Jellyfin version `10.10.7` before upgrading,
+  and beware that the migration may take several hours depending on your library size and state.
+  The process must not be interrupted.
 
 - A new hardening flag, `glibcxxassertions` was made available, corresponding to the glibc `_GLIBCXX_ASSERTIONS` option.
 
