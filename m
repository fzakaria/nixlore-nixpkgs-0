From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] libmusicbrainz: libmusicbrainz_3 -> libmusicbrainz_5
Date: Tue, 16 Sep 2025 02:26:11 +0000
Message-ID: <443319.patch.4196905d20a4@nixpkgs.nixlore.dev>
In-Reply-To: <443319@nixpkgs.nixlore.dev>
References: <443319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443319/commits/4196905d20a47a8cbe31473a2bc40a72a36be9b2
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9e60748213ea..f042d1bac250 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8187,7 +8187,7 @@ with pkgs;
 
   libmusicbrainz5 = callPackage ../development/libraries/libmusicbrainz/5.x.nix { };
 
-  libmusicbrainz = libmusicbrainz3;
+  libmusicbrainz = libmusicbrainz5;
 
   libosmscout = libsForQt5.callPackage ../development/libraries/libosmscout { };
 
