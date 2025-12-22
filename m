From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] python3Packages.python-vpn-local-agent: update src.repo, meta.homepage
Date: Mon, 22 Dec 2025 19:28:29 +0000
Message-ID: <473395.patch.60f25b3c1b5b@nixpkgs.nixlore.dev>
In-Reply-To: <473395@nixpkgs.nixlore.dev>
References: <473395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473395/commits/60f25b3c1b5b2e5d402d0de1c047108be1e1bee9
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/proton-vpn-local-agent/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/proton-vpn-local-agent/default.nix b/pkgs/development/python-modules/proton-vpn-local-agent/default.nix
index 8fcc2f597627..c18d54b155d2 100644
--- a/pkgs/development/python-modules/proton-vpn-local-agent/default.nix
+++ b/pkgs/development/python-modules/proton-vpn-local-agent/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
 
   src = fetchFromGitHub {
     owner = "ProtonVPN";
-    repo = "python-proton-vpn-local-agent";
+    repo = "local-agent-rs";
     rev = version;
     hash = "sha256-rk3wi6q0UDuwh5yhLBqdLYsJxVqhlI+Yc7HZsiAU1Y8=";
   };
@@ -65,7 +65,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Proton VPN local agent written in Rust with Python bindings";
-    homepage = "https://github.com/ProtonVPN/python-proton-vpn-local-agent";
+    homepage = "https://github.com/ProtonVPN/local-agent-rs";
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
