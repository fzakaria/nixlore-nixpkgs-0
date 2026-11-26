From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] autogen: enable structuredAttrs
Date: Thu, 26 Nov 2026 11:04:37 +0000
Message-ID: <593566.patch.cdca1674fc57@nixpkgs.nixlore.dev>
In-Reply-To: <593566@nixpkgs.nixlore.dev>
References: <593566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593566/commits/cdca1674fc575ed4a261d35c97ad8713b6933ce0
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autogen/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/au/autogen/package.nix b/pkgs/by-name/au/autogen/package.nix
index 7248df1c1205..12e26743e826 100644
--- a/pkgs/by-name/au/autogen/package.nix
+++ b/pkgs/by-name/au/autogen/package.nix
@@ -152,6 +152,8 @@ stdenv.mkDerivation (finalAttrs: {
     done
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Automated text and program generation tool";
     license = with lib.licenses; [
