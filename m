From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jazz2-content: set pname
Date: Tue, 03 Feb 2026 22:12:24 +0000
Message-ID: <486707.patch.79dc94c1da2a@nixpkgs.nixlore.dev>
In-Reply-To: <486707@nixpkgs.nixlore.dev>
References: <486707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486707/commits/79dc94c1da2a76c123107916211a47713f0ee5c5
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jazz2-content/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ja/jazz2-content/package.nix b/pkgs/by-name/ja/jazz2-content/package.nix
index 39a8661412e2..783b0dc1e359 100644
--- a/pkgs/by-name/ja/jazz2-content/package.nix
+++ b/pkgs/by-name/ja/jazz2-content/package.nix
@@ -6,6 +6,8 @@
 
 runCommandLocal "jazz2-content"
   {
+    pname = "jazz2-content";
+
     inherit (jazz2) version src;
 
     meta = (removeAttrs jazz2.meta [ "mainProgram" ]) // {
