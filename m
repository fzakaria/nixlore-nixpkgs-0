From: "Antoine Cotten" <hello@acotten.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio: remove nested passthru attribute
Date: Mon, 18 May 2026 20:30:04 +0000
Message-ID: <521705.patch.f87040fdde84@nixpkgs.nixlore.dev>
In-Reply-To: <521705@nixpkgs.nixlore.dev>
References: <521705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521705/commits/f87040fdde84d984984b2e67477130d5e6396135
X-GitHub-Login: antoineco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/obs-studio/wrapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/obs-studio/wrapper.nix b/pkgs/applications/video/obs-studio/wrapper.nix
index a60e955ad6bb..7e8cf6e3af9c 100644
--- a/pkgs/applications/video/obs-studio/wrapper.nix
+++ b/pkgs/applications/video/obs-studio/wrapper.nix
@@ -62,6 +62,6 @@ symlinkJoin {
 
   inherit (obs-studio) meta;
   passthru = obs-studio.passthru // {
-    passthru.unwrapped = obs-studio;
+    unwrapped = obs-studio;
   };
 }
