From: "Daylin Morgan" <me@dayl.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nitter: mark broken
Date: Sun, 25 Oct 2026 17:02:47 +0000
Message-ID: <578899.patch.b41d567a5bf2@nixpkgs.nixlore.dev>
In-Reply-To: <578899@nixpkgs.nixlore.dev>
References: <578899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578899/commits/b41d567a5bf240d63c7ea458eb44d6b728aedfce
X-GitHub-Login: daylinmorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nitter/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ni/nitter/package.nix b/pkgs/by-name/ni/nitter/package.nix
index 2da1b0e2222c..52c899bb3af8 100644
--- a/pkgs/by-name/ni/nitter/package.nix
+++ b/pkgs/by-name/ni/nitter/package.nix
@@ -45,6 +45,7 @@ buildNimPackage (
     };
 
     meta = {
+      broken = true; # requires pcre support, but nim only supports pcre v1
       homepage = "https://github.com/zedeus/nitter";
       description = "Alternative Twitter front-end";
       license = lib.licenses.agpl3Only;
