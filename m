From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] yt-dlp: `__structuredAttrs = true;`
Date: Sun, 14 Jun 2026 00:12:30 +0000
Message-ID: <531500.patch.0d2f565f17b6@nixpkgs.nixlore.dev>
In-Reply-To: <531500@nixpkgs.nixlore.dev>
References: <531500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531500/commits/0d2f565f17b617b2fe80a19ede36744aad7d8aa4
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yt/yt-dlp/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/yt/yt-dlp/package.nix b/pkgs/by-name/yt/yt-dlp/package.nix
index c5022c94606e..43b30f1e0233 100644
--- a/pkgs/by-name/yt/yt-dlp/package.nix
+++ b/pkgs/by-name/yt/yt-dlp/package.nix
@@ -54,6 +54,7 @@ python3Packages.buildPythonApplication rec {
     ''}
   '';
 
+  __structuredAttrs = true;
   outputs = [
     "out"
     "man"
