From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chainctl: 0.2.416 -> 0.2.423
Date: Tue, 08 Dec 2026 19:12:47 +0000
Message-ID: <599540.patch.829b56c8788e@nixpkgs.nixlore.dev>
In-Reply-To: <599540@nixpkgs.nixlore.dev>
References: <599540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599540/commits/829b56c8788e6160c3c5547620449cc808d321bf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chainctl/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ch/chainctl/package.nix b/pkgs/by-name/ch/chainctl/package.nix
index c48304a46bf4..ad529496601b 100644
--- a/pkgs/by-name/ch/chainctl/package.nix
+++ b/pkgs/by-name/ch/chainctl/package.nix
@@ -9,7 +9,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "chainctl";
-  version = "0.2.416";
+  version = "0.2.423";
 
   # Upstream installer: https://edu.chainguard.dev/chainguard/chainctl-usage/how-to-install-chainctl/
   src =
@@ -57,19 +57,19 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       {
         x86_64-linux = fetchurl {
           url = "${base}/chainctl_linux_x86_64";
-          hash = "sha256-ZrudD1Zw4ca+Vs/Arsnx0N3sgOGkR4Cm9ZSu48eCSnY=";
+          hash = "sha256-/Q1V+xxvaKQJLlzLmhkZNz7kvflph5+LpX6jz7loA8M=";
         };
         aarch64-linux = fetchurl {
           url = "${base}/chainctl_linux_arm64";
-          hash = "sha256-kc9V+5SPt2VYOyePS4Rmpqir7FklYBlTRRI71HW3BjQ=";
+          hash = "sha256-rm5LSB3RoU/qMQ5nyrDLMpyEo/xkQuoD84Fd8ETpOHg=";
         };
         x86_64-darwin = fetchurl {
           url = "${base}/chainctl_darwin_x86_64";
-          hash = "sha256-xbqx84JM6RC1Iae65oiiU4FycbCyNVrBDvDalNeyC7E=";
+          hash = "sha256-jXtiB6FtSK7cRsS9xZ6pLILQwKabJm5EzzqfbbktkoA=";
         };
         aarch64-darwin = fetchurl {
           url = "${base}/chainctl_darwin_arm64";
-          hash = "sha256-9quHYv8WFuvONOG19BusaPIHZuhXREe1jDB7BSBTZ4c=";
+          hash = "sha256-opdYdwQamKzJ/3as/1r2+Djf5ZTaBveP16ZX0vcM1CA=";
         };
       };
 
