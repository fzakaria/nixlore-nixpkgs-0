From: "Stefan Nuernberger" <kabelfrickler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] doc/tauri: document hook dontTauriFixup
Date: Sun, 01 Feb 2026 12:35:53 +0000
Message-ID: <485921.patch.88db5b0738a3@nixpkgs.nixlore.dev>
In-Reply-To: <485921@nixpkgs.nixlore.dev>
References: <485921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485921/commits/88db5b0738a354ee1b4704774e51c8d441ce3af6
X-GitHub-Login: snue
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
