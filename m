From: "Grant Yang" <38170305+ROTARTSI82@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mathematica: 14.3.0 -> 15 https://writings.stephenwolfram.com/2026/06/launching-version-15-of-wolfram-language-mathematica-built-in-useful-ai-lots-of-new-core-functionality/
Date: Mon, 22 Jun 2026 23:09:28 +0000
Message-ID: <534415.patch.fd0954029a6b@nixpkgs.nixlore.dev>
In-Reply-To: <534415@nixpkgs.nixlore.dev>
References: <534415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534415/commits/fd0954029a6b8f525702458a6d070142d0865649
X-GitHub-Login: ROTARTSI82
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mathematica/versions.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/ma/mathematica/versions.nix b/pkgs/by-name/ma/mathematica/versions.nix
index 67ae0e5d3086..5fbd2ecd61b0 100644
--- a/pkgs/by-name/ma/mathematica/versions.nix
+++ b/pkgs/by-name/ma/mathematica/versions.nix
@@ -4,6 +4,20 @@
     nix --extra-experimental-features nix-command hash file <installer-file>
 */
 [
+  {
+    version = "15.0.0";
+    lang = "en";
+    language = "English";
+    hash = "sha256-3xEWSCe4g8utJre7h6pr3uADh0VrDN+gh4Ye7eREyLw=";
+    installer = "Wolfram_15_LIN.sh";
+  }
+  {
+    version = "15.0.0";
+    lang = "en";
+    language = "English";
+    hash = "sha256-5GulP3FM7p/RBKJskVzywPGJMS90GNATpczcceKmUKo=";
+    installer = "Wolfram_15.sh";
+  }
   {
     version = "14.3.0";
     lang = "en";
