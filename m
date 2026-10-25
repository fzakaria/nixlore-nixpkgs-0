From: "Daylin Morgan" <me@dayl.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] promexplorer: mark broken
Date: Sun, 25 Oct 2026 17:02:50 +0000
Message-ID: <578899.patch.619db590783e@nixpkgs.nixlore.dev>
In-Reply-To: <578899@nixpkgs.nixlore.dev>
References: <578899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578899/commits/619db590783e3bf92d1d51690a6de43b60bbd21f
X-GitHub-Login: daylinmorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/promexplorer/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pr/promexplorer/package.nix b/pkgs/by-name/pr/promexplorer/package.nix
index 697e6af95225..abf79b086c1c 100644
--- a/pkgs/by-name/pr/promexplorer/package.nix
+++ b/pkgs/by-name/pr/promexplorer/package.nix
@@ -16,6 +16,7 @@ buildNimPackage (finalAttrs: {
   lockFile = ./lock.json;
 
   meta = {
+    broken = true; # requires pcre support, but nim only supports pcre v1
     description = "Simple tool to explore prometheus exporter metrics";
     homepage = "https://github.com/marcusramberg/promexplorer";
     license = lib.licenses.mit;
