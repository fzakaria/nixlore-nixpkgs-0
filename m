From: "notwinder" <winderdawshmaster@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sing-box: 1.11.15 -> 1.12.1
Date: Tue, 19 Aug 2025 01:45:18 +0000
Message-ID: <434883.patch.0a168947b37c@nixpkgs.nixlore.dev>
In-Reply-To: <434883@nixpkgs.nixlore.dev>
References: <434883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434883/commits/0a168947b37ce8af6b57650edd0c672c9b049d33
X-GitHub-Login: NotWinder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sing-box/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/sing-box/package.nix b/pkgs/by-name/si/sing-box/package.nix
index 6f558689e0d5..b44c2f0faff2 100644
--- a/pkgs/by-name/si/sing-box/package.nix
+++ b/pkgs/by-name/si/sing-box/package.nix
@@ -10,7 +10,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "sing-box";
-  version = "1.11.15";
+  version = "1.12.1";
 
   src = fetchFromGitHub {
     owner = "SagerNet";
