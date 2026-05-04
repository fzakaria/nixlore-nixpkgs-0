From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] loadwatch: 1.1-4-g868bd29 -> 1.1-unstable-2026-05-04
Date: Mon, 04 May 2026 14:40:35 +0000
Message-ID: <516512.c4371954129@nixpkgs.nixlore.dev>
In-Reply-To: <516512@nixpkgs.nixlore.dev>
References: <516512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516512#issuecomment-4371954129
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so now this can be transferred just into

```
diff --git a/pkgs/by-name/lo/loadwatch/package.nix b/pkgs/by-name/lo/loadwatch/package.nix
index d3db7c30cd5b..a52c4a554f66 100644
--- a/pkgs/by-name/lo/loadwatch/package.nix
+++ b/pkgs/by-name/lo/loadwatch/package.nix
@@ -6,12 +6,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "loadwatch";
-  version = "1.1-4-g868bd29";
+  version = "1.1-5-gf79b9cf";
 
   src = fetchFromSourcehut {
     owner = "~woffs";
     repo = "loadwatch";
-    hash = "sha256-/4kfGdpYJWQyb7mRaVUpyQQC5VP96bDsBDfM3XhcJXw=";
+    hash = "sha256-CNf3NpTbTfFQDg0G/I7ydH7ML4YNd8TlvPv8+RVa/sI=";
     rev = finalAttrs.version;
   };

```
