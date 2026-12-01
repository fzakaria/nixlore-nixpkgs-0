From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] carapace: 1.8.2 -> 1.8.5
Date: Tue, 01 Dec 2026 19:25:01 +0000
Message-ID: <596226.patch.3509c9a06905@nixpkgs.nixlore.dev>
In-Reply-To: <596226@nixpkgs.nixlore.dev>
References: <596226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596226/commits/3509c9a069059c78d7687eace298272837de54ea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/carapace/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/carapace/package.nix b/pkgs/by-name/ca/carapace/package.nix
index 31185342afaf..17a109581b65 100644
--- a/pkgs/by-name/ca/carapace/package.nix
+++ b/pkgs/by-name/ca/carapace/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "carapace";
-  version = "1.8.2";
+  version = "1.8.5";
 
   src = fetchFromGitHub {
     owner = "carapace-sh";
     repo = "carapace-bin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BdXQGFqqcsOmPvM9kf+lwXKQkmT6Jr4jua5ivovTVZg=";
+    hash = "sha256-VgxZcHZ61g+50ndJw2JHC5rV7z+r2FOWlWy1H6f/RTQ=";
   };
 
-  vendorHash = "sha256-Kc5kecKPUOPK6bTnFxe9gtey5LobK8h0hgkJEENI7ek=";
+  vendorHash = "sha256-zn4tKI/CW0BkoU0zSyf0LPkQO7e/FsZKIJeCiqQa/ns=";
 
   proxyVendor = true;
 
