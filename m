From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] solanum: unbreak on darwin
Date: Tue, 01 Dec 2026 13:00:45 +0000
Message-ID: <596097.patch.a036ec8e486c@nixpkgs.nixlore.dev>
In-Reply-To: <596097@nixpkgs.nixlore.dev>
References: <596097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596097/commits/a036ec8e486c36a68e90b82eddef1f32cd145ca1
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/by-name/so/solanum/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/so/solanum/package.nix b/pkgs/by-name/so/solanum/package.nix
index 5ab017dbeded..3862e7b1d593 100644
--- a/pkgs/by-name/so/solanum/package.nix
+++ b/pkgs/by-name/so/solanum/package.nix
@@ -85,7 +85,6 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = {
-    broken = stdenv.hostPlatform.isDarwin;
     description = "IRCd for unified networks";
     homepage = "https://github.com/solanum-ircd/solanum";
     license = lib.licenses.gpl2Plus;
