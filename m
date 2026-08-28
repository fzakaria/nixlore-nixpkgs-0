From: "Srylax" <71783705+Srylax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] step-agent: 0.67.3 -> 0.69.2
Date: Fri, 28 Aug 2026 14:53:35 +0000
Message-ID: <557417.patch.941658e1f77c@nixpkgs.nixlore.dev>
In-Reply-To: <557417@nixpkgs.nixlore.dev>
References: <557417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557417/commits/941658e1f77c679b82100854a27ae59f185adc36
X-GitHub-Login: Srylax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/step-agent/package.nix | 6 +++---
 pkgs/by-name/st/step-agent/update.sh   | 0
 2 files changed, 3 insertions(+), 3 deletions(-)
 mode change 100644 => 100755 pkgs/by-name/st/step-agent/update.sh

diff --git a/pkgs/by-name/st/step-agent/package.nix b/pkgs/by-name/st/step-agent/package.nix
index b61f24cf84b7..f74997813d81 100644
--- a/pkgs/by-name/st/step-agent/package.nix
+++ b/pkgs/by-name/st/step-agent/package.nix
@@ -12,17 +12,17 @@
   tpm2-tss,
 }:
 let
-  version = "0.67.3";
+  version = "0.69.2";
 
   srcs = {
     x86_64-linux = fetchurl {
       url = "https://packages.smallstep.com/stable/step-agent/linux/${version}/step-agent_${version}_linux_amd64.tar.gz";
-      sha256 = "sha256-sTZ6dNjyRwCWHWROUKCpq1rb8n9lT0cGOUOUpui9NJM=";
+      sha256 = "sha256-HIIXGIczw6bqVY05mTaCW0JhZNbgHW8cDKSmeUTzSf0=";
     };
 
     aarch64-linux = fetchurl {
       url = "https://packages.smallstep.com/stable/step-agent/linux/${version}/step-agent_${version}_linux_arm64.tar.gz";
-      sha256 = "sha256-0Vefuc+Xnx8x6Gu+WuS4zTHDIMepY593uFi3JKD+hrk=";
+      sha256 = "sha256-ENT7vn0YqpMX1SrdFTTo3ZV1aVKl2lqZ8e6vwUqDgk4=";
     };
   };
 in
diff --git a/pkgs/by-name/st/step-agent/update.sh b/pkgs/by-name/st/step-agent/update.sh
old mode 100644
new mode 100755
