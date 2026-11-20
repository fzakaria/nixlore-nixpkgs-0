From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flannel: 0.28.10 -> 0.28.11
Date: Fri, 20 Nov 2026 17:45:03 +0000
Message-ID: <590936.patch.b2ccaefc62f8@nixpkgs.nixlore.dev>
In-Reply-To: <590936@nixpkgs.nixlore.dev>
References: <590936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590936/commits/b2ccaefc62f81b0ffa6ceb46398e074de6832ca3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flannel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/flannel/package.nix b/pkgs/by-name/fl/flannel/package.nix
index 30d3c35c783d..c34754438fc7 100644
--- a/pkgs/by-name/fl/flannel/package.nix
+++ b/pkgs/by-name/fl/flannel/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule rec {
   pname = "flannel";
-  version = "0.28.10";
+  version = "0.28.11";
   rev = "v${version}";
 
-  vendorHash = "sha256-9HwyiDD61IXw+VguHDXyG8Oa17TONciD3pUo8ybcANM=";
+  vendorHash = "sha256-Ub1U73XxeONadVJwKJ0lDWY1EJfArVpOfCPKxT8Gpsc=";
 
   src = fetchFromGitHub {
     inherit rev;
     owner = "flannel-io";
     repo = "flannel";
-    sha256 = "sha256-RqTdSaB1KLjlgBFYGaecp/Cij1qOWVq0RuvPDYQ70xg=";
+    sha256 = "sha256-FCz16X/pBt7yQjPGVOcOtjvUNiM+7fMlHPhl5/34jPE=";
   };
 
   ldflags = [ "-X github.com/flannel-io/flannel/pkg/version.Version=${rev}" ];
