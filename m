From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnsproxy: 0.86.0 -> 0.87.1
Date: Tue, 08 Dec 2026 02:17:04 +0000
Message-ID: <599053.patch.03bac6aea9a1@nixpkgs.nixlore.dev>
In-Reply-To: <599053@nixpkgs.nixlore.dev>
References: <599053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599053/commits/03bac6aea9a1ac5c9e8810d980d54d8a105e961d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dnsproxy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dn/dnsproxy/package.nix b/pkgs/by-name/dn/dnsproxy/package.nix
index 7bff7b2612f7..5ad353578560 100644
--- a/pkgs/by-name/dn/dnsproxy/package.nix
+++ b/pkgs/by-name/dn/dnsproxy/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "dnsproxy";
-  version = "0.86.0";
+  version = "0.87.1";
 
   src = fetchFromGitHub {
     owner = "AdguardTeam";
     repo = "dnsproxy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-c3sc1x/uagGkky9PSCx2jZJoJFJu5cCYgQsUi9Xi5Jc=";
+    hash = "sha256-8kOdAMdR4vdxc/AL35E99vFZg9kNLGctLnh60Ixe7iM=";
   };
 
-  vendorHash = "sha256-ARWclLxJPv48IjKpwG0g0i4cRQJYWomlI6nwDziVwi0=";
+  vendorHash = "sha256-RJTP+c90w/ZzoB9tJAdbNQ3C95jDqMw201KRAG31VL0=";
 
   ldflags = [
     "-s"
