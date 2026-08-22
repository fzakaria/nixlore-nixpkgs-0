From: "Connor Alecks" <git@econnah.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lazyspotify: mark as broken
Date: Sat, 22 Aug 2026 17:52:22 +0000
Message-ID: <555460.patch.6c7d52b81b63@nixpkgs.nixlore.dev>
In-Reply-To: <555460@nixpkgs.nixlore.dev>
References: <555460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555460/commits/6c7d52b81b6378b6da8f19c4f8be7d32d5c4a30d
X-GitHub-Login: notaclementine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lazyspotify/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/la/lazyspotify/package.nix b/pkgs/by-name/la/lazyspotify/package.nix
index 99c7d0c7d45f..3867356eb25c 100644
--- a/pkgs/by-name/la/lazyspotify/package.nix
+++ b/pkgs/by-name/la/lazyspotify/package.nix
@@ -43,5 +43,6 @@ buildGoModule (finalAttrs: {
     maintainers = with lib.maintainers; [
       eConnah
     ];
+    broken = true;
   };
 })
