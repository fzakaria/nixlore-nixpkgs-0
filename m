From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] tsm-client: enable `__structuredAttrs`
Date: Sat, 01 Aug 2026 19:09:17 +0000
Message-ID: <548168.patch.2e6f284d575c@nixpkgs.nixlore.dev>
In-Reply-To: <548168@nixpkgs.nixlore.dev>
References: <548168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548168/commits/2e6f284d575cc550652f8666d0074e22f2c26a12
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ts/tsm-client/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ts/tsm-client/package.nix b/pkgs/by-name/ts/tsm-client/package.nix
index c8ea3e004466..647afd116ab2 100644
--- a/pkgs/by-name/ts/tsm-client/package.nix
+++ b/pkgs/by-name/ts/tsm-client/package.nix
@@ -100,6 +100,8 @@ let
     };
     inherit meta passthru;
 
+    __structuredAttrs = true;
+
     nativeBuildInputs = [
       autoPatchelfHook
       rpmextract
