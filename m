From: "shivaraj-bh" <me@shivaraj-bh.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wkhtmltopdf: Add `aarch64-darwin` to supported platforms
Date: Thu, 27 Nov 2025 11:33:23 +0000
Message-ID: <465567.patch.ead50bb67d66@nixpkgs.nixlore.dev>
In-Reply-To: <465567@nixpkgs.nixlore.dev>
References: <465567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465567/commits/ead50bb67d66a1f894d961a0e73767e5f1627505
X-GitHub-Login: shivaraj-bh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wk/wkhtmltopdf/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/wk/wkhtmltopdf/package.nix b/pkgs/by-name/wk/wkhtmltopdf/package.nix
index 6f13592bc748..71ddc52e5886 100644
--- a/pkgs/by-name/wk/wkhtmltopdf/package.nix
+++ b/pkgs/by-name/wk/wkhtmltopdf/package.nix
@@ -120,6 +120,7 @@ stdenv.mkDerivation (
       ];
       platforms = [
         "x86_64-darwin"
+        "aarch64-darwin"
         "x86_64-linux"
         "aarch64-linux"
       ];
