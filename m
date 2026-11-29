From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mihomo: enable structuredAttrs
Date: Sun, 29 Nov 2026 23:13:15 +0000
Message-ID: <595282.patch.085a02512ab6@nixpkgs.nixlore.dev>
In-Reply-To: <595282@nixpkgs.nixlore.dev>
References: <595282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595282/commits/085a02512ab64febca7e99bc69a0eb6dcbf28c04
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mihomo/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/mi/mihomo/package.nix b/pkgs/by-name/mi/mihomo/package.nix
index e5e697a04d19..cb6c17bb1d0f 100644
--- a/pkgs/by-name/mi/mihomo/package.nix
+++ b/pkgs/by-name/mi/mihomo/package.nix
@@ -10,6 +10,8 @@ buildGoModule rec {
   pname = "mihomo";
   version = "1.19.34";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "MetaCubeX";
     repo = "mihomo";
