From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/hooks: mention that writableTmpDirAsHomeHook can be used in specific build phases
Date: Mon, 24 Aug 2026 13:46:44 +0000
Message-ID: <556075.patch.20f318651a81@nixpkgs.nixlore.dev>
In-Reply-To: <556075@nixpkgs.nixlore.dev>
References: <556075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556075/commits/20f318651a81ce07cfe060a3296f60dd79422bfd
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/hooks/writable-tmpdir-as-home-hook.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/hooks/writable-tmpdir-as-home-hook.section.md b/doc/hooks/writable-tmpdir-as-home-hook.section.md
index 2e530ff12e2a..407a0e7e38e6 100644
--- a/doc/hooks/writable-tmpdir-as-home-hook.section.md
+++ b/doc/hooks/writable-tmpdir-as-home-hook.section.md
@@ -2,4 +2,4 @@
 
 This setup hook provides a writable home directory for packages that require it.
 
-To use, just add the hook to the `nativeBuildInputs` of the package.
+To use, just add the hook to the `nativeBuildInputs` (or `nativeCheckInputs`, `nativeInstallCheckInputs`, etc.) of the package.
