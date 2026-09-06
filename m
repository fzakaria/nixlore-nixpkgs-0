From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ibmcloud-cli: 2.46.0 -> 2.47.1
Date: Sun, 06 Sep 2026 06:01:49 +0000
Message-ID: <560436.patch.fc6dafe1bf0c@nixpkgs.nixlore.dev>
In-Reply-To: <560436@nixpkgs.nixlore.dev>
References: <560436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560436/commits/fc6dafe1bf0cbe107beca574c3fb3c35dd61543e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ib/ibmcloud-cli/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ib/ibmcloud-cli/package.nix b/pkgs/by-name/ib/ibmcloud-cli/package.nix
index 523178e13ab7..7e8040a8e251 100644
--- a/pkgs/by-name/ib/ibmcloud-cli/package.nix
+++ b/pkgs/by-name/ib/ibmcloud-cli/package.nix
@@ -25,18 +25,18 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ibmcloud-cli";
-  version = "2.46.0";
+  version = "2.47.1";
 
   src = fetchurl {
     url = "https://download.clis.cloud.ibm.com/ibm-cloud-cli/${finalAttrs.version}/binaries/IBM_Cloud_CLI_${finalAttrs.version}_${platform}.tgz";
     hash =
       {
-        "aarch64-darwin" = "sha256-BxSEmQNIiT3nbBFQdVdo7bJsqtZfq35DyxlJX70/EmU=";
-        "x86_64-linux" = "sha256-0FaW6eaJJ5YQWjfMIXf4I5spjG8kFeqwH2vm9BNTBzI=";
-        "aarch64-linux" = "sha256-wZYB9SCIJWl6rZGJnRTevsl/sE2Rel1m6LIp+ZilYng=";
-        "i686-linux" = "sha256-Ns6tyj1O7NFirhrX3uZHo9PfzVHRLWFT1s+FUsHVM80=";
-        "powerpc64le-linux" = "sha256-9uRDpXoegEpEqbp5JDTI4DmoTD2mS2qE3yJNa4wKlPE=";
-        "s390x-linux" = "sha256-3Ayp7CkZvwZNKXF0zcQi4rMIa3h2kTnRUHYB/e3P7+E=";
+        "aarch64-darwin" = "sha256-O80p4z48XAwCLzsevRGaG7ToxAGCo4TiNk2ywqjX4HU=";
+        "x86_64-linux" = "sha256-JFWl74Tb9Z4Dwc8XDndCPOHsVmBv4o1jP8Mf/xxgpdY=";
+        "aarch64-linux" = "sha256-KCD2FgXagbqY+BdYoY2Z1trIcxdnBlzMsri+8e+afFs=";
+        "i686-linux" = "sha256-wCCZJ9NI8R5IYQuPxnaXHlCSwIMy6kPfK31zR3jXlJ8=";
+        "powerpc64le-linux" = "sha256-eZ20zfHWQaYa8RoPDa4AeF/aq1hoS4VZ9WaPHZLUrzI=";
+        "s390x-linux" = "sha256-95YRRR/vBOW28JbUIJMMaEyegC7UTKhqlmPf+ijEN50=";
       }
       .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
   };
