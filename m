From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] lib/systems: remove unused `linux-kernel.Major` field
Date: Mon, 01 Jun 2026 16:28:03 +0000
Message-ID: <526774.patch.53f91beef895@nixpkgs.nixlore.dev>
In-Reply-To: <526774@nixpkgs.nixlore.dev>
References: <526774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526774/commits/53f91beef8956255656ed88407afb5a1f61ca5ea
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/platforms.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
index a9c70cad19f9..91fcbe3862e4 100644
--- a/lib/systems/platforms.nix
+++ b/lib/systems/platforms.nix
@@ -305,7 +305,6 @@ rec {
   armv7l-hf-multiplatform = {
     linux-kernel = {
       name = "armv7l-hf-multiplatform";
-      Major = "2.6"; # Using "2.6" enables 2.6 kernel syscalls in glibc.
       baseConfig = "defconfig";
       DTB = true;
       autoModules = true;
