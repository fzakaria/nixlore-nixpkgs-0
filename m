From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libeduvpn-common: enable structuredAttrs
Date: Wed, 04 Nov 2026 11:41:22 +0000
Message-ID: <583160.patch.6a06260f38eb@nixpkgs.nixlore.dev>
In-Reply-To: <583160@nixpkgs.nixlore.dev>
References: <583160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583160/commits/6a06260f38eb101da86559f6b974ef1f570e107a
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libeduvpn-common/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libeduvpn-common/package.nix b/pkgs/by-name/li/libeduvpn-common/package.nix
index 7446a029f15f..12869ebc0b3e 100644
--- a/pkgs/by-name/li/libeduvpn-common/package.nix
+++ b/pkgs/by-name/li/libeduvpn-common/package.nix
@@ -8,6 +8,8 @@ buildGoModule (finalAttrs: {
   pname = "libeduvpn-common";
   version = "5.0.3";
 
+  __structuredAttrs = true;
+
   src = fetchFromCodeberg {
     owner = "eduVPN";
     repo = "eduvpn-common";
