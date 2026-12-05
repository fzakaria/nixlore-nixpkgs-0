From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pop: enable structuredAttrs
Date: Sat, 05 Dec 2026 20:19:06 +0000
Message-ID: <598089.patch.2898896ecfed@nixpkgs.nixlore.dev>
In-Reply-To: <598089@nixpkgs.nixlore.dev>
References: <598089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598089/commits/2898896ecfed660b2f9bdcf4538064aa80c5513a
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pop/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/po/pop/package.nix b/pkgs/by-name/po/pop/package.nix
index b5a0328c3f6c..ae598c97d5e5 100644
--- a/pkgs/by-name/po/pop/package.nix
+++ b/pkgs/by-name/po/pop/package.nix
@@ -49,6 +49,8 @@ buildGoModule (finalAttrs: {
 
   passthru.updateScript = nix-update-script { };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Send emails from your terminal";
     homepage = "https://github.com/charmbracelet/pop";
