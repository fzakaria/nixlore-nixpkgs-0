From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] hunspellDictsChromium.en_GB: fix typo in alias
Date: Fri, 30 Oct 2026 01:25:24 +0000
Message-ID: <580768.patch.5ffb3f7d3ec0@nixpkgs.nixlore.dev>
In-Reply-To: <580768@nixpkgs.nixlore.dev>
References: <580768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580768/commits/5ffb3f7d3ec0d6d1bb107aedbefdaf72f2d68efb
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hunspell/dictionaries-chromium.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/hu/hunspell/dictionaries-chromium.nix b/pkgs/by-name/hu/hunspell/dictionaries-chromium.nix
index d221c0a8d1bf..d2bc1e74082c 100644
--- a/pkgs/by-name/hu/hunspell/dictionaries-chromium.nix
+++ b/pkgs/by-name/hu/hunspell/dictionaries-chromium.nix
@@ -68,7 +68,7 @@ rec {
     shortDescription = "English (United States)";
   };
 
-  en_GB = en-us;
+  en_GB = en-gb;
   en-gb = mkDictFromChromium {
     shortName = "en-gb";
     dictFileName = "en-GB-10-1.bdic";
