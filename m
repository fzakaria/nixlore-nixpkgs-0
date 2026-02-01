From: "Stefan Nuernberger" <kabelfrickler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] doc/tauri: document hook dontTauriFixup
Date: Sun, 01 Feb 2026 07:40:39 +0000
Message-ID: <485860.patch.ebffc50a8704@nixpkgs.nixlore.dev>
In-Reply-To: <485860@nixpkgs.nixlore.dev>
References: <485860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485860/commits/ebffc50a87044608c86b6fb4e878498ad6215c9d
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/hooks/tauri.section.md | 4 ++++
 doc/redirects.json         | 3 +++
 2 files changed, 7 insertions(+)

diff --git a/doc/hooks/tauri.section.md b/doc/hooks/tauri.section.md
index 6804e4b5a055..0eb1740644b4 100644
--- a/doc/hooks/tauri.section.md
+++ b/doc/hooks/tauri.section.md
@@ -79,6 +79,10 @@ The [bundle type](https://tauri.app/v1/guides/building/) to build.
 
 Disables using `tauriBuildHook`.
 
+#### `dontTauriFixup` {#dont-tauri-fixup}
+
+Disables the `tauriFixupHook` pre fixup phase.
+
 #### `dontTauriInstall` {#dont-tauri-install}
 
 Disables using `tauriInstallPostBuildHook` and `tauriInstallHook`.
diff --git a/doc/redirects.json b/doc/redirects.json
index 47e81a920cda..05275eb771a0 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -2671,6 +2671,9 @@
   "dont-tauri-build": [
     "index.html#dont-tauri-build"
   ],
+  "dont-tauri-fixup": [
+    "index.html#dont-tauri-fixup"
+  ],
   "dont-tauri-install": [
     "index.html#dont-tauri-install"
   ],
