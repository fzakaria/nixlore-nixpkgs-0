From: "ridanit-ruma" <minenaturecrew@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] zyris-lite: init at 0.3.0
Date: Thu, 08 Oct 2026 19:23:49 +0000
Message-ID: <571835.patch.7c895704c718@nixpkgs.nixlore.dev>
In-Reply-To: <571835@nixpkgs.nixlore.dev>
References: <571835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571835/commits/7c895704c71883c584a548471bdaf5a5171e1f77
X-GitHub-Login: ridanit-ruma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Attacca agent (Walrus Lab), model deepseek-flash
---
 pkgs/by-name/zy/zyris-lite/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)
 create mode 100644 pkgs/by-name/zy/zyris-lite/package.nix

diff --git a/pkgs/by-name/zy/zyris-lite/package.nix b/pkgs/by-name/zy/zyris-lite/package.nix
new file mode 100644
index 000000000000..00fba09d671c
--- /dev/null
+++ b/pkgs/by-name/zy/zyris-lite/package.nix
@@ -0,0 +1,7 @@
+{
+  zyris,
+}:
+
+zyris.override {
+  withLite = true;
+}
