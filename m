From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] riseup-vpn: enable structuredAttrs
Date: Fri, 30 Oct 2026 01:16:02 +0000
Message-ID: <580764.patch.9b5d3daf2d52@nixpkgs.nixlore.dev>
In-Reply-To: <580764@nixpkgs.nixlore.dev>
References: <580764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580764/commits/9b5d3daf2d52fb358912ac194bc7c4f347ad452f
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/riseup-vpn/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ri/riseup-vpn/package.nix b/pkgs/by-name/ri/riseup-vpn/package.nix
index 90ed5a75cda0..ab500520699f 100644
--- a/pkgs/by-name/ri/riseup-vpn/package.nix
+++ b/pkgs/by-name/ri/riseup-vpn/package.nix
@@ -21,6 +21,9 @@
 buildGoModule (finalAttrs: {
   pname = "${provider}-vpn";
   version = "0.24.8";
+
+  __structuredAttrs = true;
+
   src = fetchFromGitLab {
     domain = "0xacab.org";
     owner = "leap";
