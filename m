From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tsm-client: enable `strictDeps`
Date: Sat, 01 Aug 2026 19:09:18 +0000
Message-ID: <548168.patch.d25d74910ade@nixpkgs.nixlore.dev>
In-Reply-To: <548168@nixpkgs.nixlore.dev>
References: <548168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548168/commits/d25d74910ade6e3a331408955304386f9e033501
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ts/tsm-client/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ts/tsm-client/package.nix b/pkgs/by-name/ts/tsm-client/package.nix
index 647afd116ab2..75700f299c03 100644
--- a/pkgs/by-name/ts/tsm-client/package.nix
+++ b/pkgs/by-name/ts/tsm-client/package.nix
@@ -101,6 +101,7 @@ let
     inherit meta passthru;
 
     __structuredAttrs = true;
+    strictDeps = true;
 
     nativeBuildInputs = [
       autoPatchelfHook
