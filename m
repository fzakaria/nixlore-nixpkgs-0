From: "Austin Eschweiler" <austin.eschweiler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] init tts-mod-vault
Date: Mon, 29 Sep 2025 22:06:46 +0000
Message-ID: <447317.patch.44dd1bd5b94f@nixpkgs.nixlore.dev>
In-Reply-To: <447317@nixpkgs.nixlore.dev>
References: <447317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447317/commits/44dd1bd5b94fbe8183900260db3a2eac589a017e
X-GitHub-Login: Eschguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/tts-mod-vault/package.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)
 create mode 100644 pkgs/by-name/tt/tts-mod-vault/package.nix

diff --git a/pkgs/by-name/tt/tts-mod-vault/package.nix b/pkgs/by-name/tt/tts-mod-vault/package.nix
new file mode 100644
index 000000000000..157127f99b4f
--- /dev/null
+++ b/pkgs/by-name/tt/tts-mod-vault/package.nix
@@ -0,0 +1,19 @@
+# tts-mod-vault.nix
+{
+  lib,
+  stdenv,
+  libbar,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation {
+  pname = "tts-mod-vault";
+  version = "v1.3.0";
+
+  src = fetchFromGitHub {
+    owner = "ryanbinns";
+    repo = "TTS-Mod-Vault";
+    rev = "v1.3.0";
+    sha256 = "0vdkjlvjc5psyb0pg7080m1p1jy3y3aqhvjywfh9fm5j0zhkwfq5";
+  };
+}
