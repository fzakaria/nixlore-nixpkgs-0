From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] astal: drop myself from maintainers
Date: Tue, 21 Jul 2026 16:26:04 +0000
Message-ID: <544276.patch.26fcc19435cd@nixpkgs.nixlore.dev>
In-Reply-To: <544276@nixpkgs.nixlore.dev>
References: <544276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544276/commits/26fcc19435cd352a2c2aadef4f204b64e7c158e8
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/astal/buildAstalModule.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/astal/buildAstalModule.nix b/pkgs/development/libraries/astal/buildAstalModule.nix
index 5d81786729bc..8f69f476d8ad 100644
--- a/pkgs/development/libraries/astal/buildAstalModule.nix
+++ b/pkgs/development/libraries/astal/buildAstalModule.nix
@@ -65,7 +65,6 @@ let
         meta = {
           homepage = "https://aylur.github.io/astal/guide/libraries/${website-path}";
           license = lib.licenses.lgpl21;
-          maintainers = with lib.maintainers; [ PerchunPak ];
           platforms = [
             "aarch64-linux"
             "x86_64-linux"
