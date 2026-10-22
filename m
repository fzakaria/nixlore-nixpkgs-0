From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] nats-top: 0.6.4 -> 0.6.5
Date: Thu, 22 Oct 2026 11:20:17 +0000
Message-ID: <577289.patch.c4df7cc5c625@nixpkgs.nixlore.dev>
In-Reply-To: <577289@nixpkgs.nixlore.dev>
References: <577289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577289/commits/c4df7cc5c625767951c8447835f2d1d625293a5a
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nats-top/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/na/nats-top/package.nix b/pkgs/by-name/na/nats-top/package.nix
index 1be44955424d..7f419d066a15 100644
--- a/pkgs/by-name/na/nats-top/package.nix
+++ b/pkgs/by-name/na/nats-top/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "nats-top";
-  version = "0.6.4";
+  version = "0.6.5";
 
   src = fetchFromGitHub {
     owner = "nats-io";
     repo = "nats-top";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yewSURZ5uFfDiSRjLmv8QU7XxTVsnZK2RvsPQ/ZEkRw=";
+    hash = "sha256-VzHPetIgPR/+1O29q1+70xry3Z6elv2CinzEn6zd9uQ=";
   };
 
-  vendorHash = "sha256-BY2WPwU6my1cqddgZvZl36KXKCpMo5RLT4bhk/b+xCM=";
+  vendorHash = "sha256-Ewq0LUSJdbaSRKD6D28XQHLoY012o9vfhup5PQ6MFts=";
 
   ldflags = [
     "-s"
