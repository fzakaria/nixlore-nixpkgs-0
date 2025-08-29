From: "fmbearmf" <77757734+fmbearmf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] widevine-cdm: add bearfm to maintainers
Date: Fri, 29 Aug 2025 09:41:07 +0000
Message-ID: <438196.patch.e1f937e38afe@nixpkgs.nixlore.dev>
In-Reply-To: <438196@nixpkgs.nixlore.dev>
References: <438196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438196/commits/e1f937e38afe25f4571ac8ec598e592dab032fbc
X-GitHub-Login: fmbearmf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/widevine-cdm/meta.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wi/widevine-cdm/meta.nix b/pkgs/by-name/wi/widevine-cdm/meta.nix
index 0361d3ee1da5..0a2ea6f1935a 100644
--- a/pkgs/by-name/wi/widevine-cdm/meta.nix
+++ b/pkgs/by-name/wi/widevine-cdm/meta.nix
@@ -3,7 +3,10 @@ lib: {
   homepage = "https://www.widevine.com";
   sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   license = lib.licenses.unfree;
-  maintainers = with lib.maintainers; [ jlamur ];
+  maintainers = with lib.maintainers; [
+    jlamur
+    bearfm
+  ];
   platforms = lib.map (lib.removeSuffix ".nix") (
     lib.filter (name: name != "meta.nix" && name != "package.nix") (
       builtins.attrNames (builtins.readDir ./.)
