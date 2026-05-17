From: "Fernando Bryan Reza Campos" <fer.rezac@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] markitdown: add top-level alias
Date: Sun, 17 May 2026 21:38:53 +0000
Message-ID: <521382.patch.c5d51591b456@nixpkgs.nixlore.dev>
In-Reply-To: <521382@nixpkgs.nixlore.dev>
References: <521382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521382/commits/c5d51591b45608482ac0af34005cf7d7cb691f26
X-GitHub-Login: Yrrrrrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/markitdown/package.nix | 5 +++++
 1 file changed, 5 insertions(+)
 create mode 100644 pkgs/by-name/ma/markitdown/package.nix

diff --git a/pkgs/by-name/ma/markitdown/package.nix b/pkgs/by-name/ma/markitdown/package.nix
new file mode 100644
index 000000000000..e1cd39804848
--- /dev/null
+++ b/pkgs/by-name/ma/markitdown/package.nix
@@ -0,0 +1,5 @@
+{ python3Packages }:
+
+(python3Packages.toPythonApplication python3Packages.markitdown).overrideAttrs (_: {
+  __structuredAttrs = true;
+})
