From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] serfdom: 0.10.2 -> 0.11.0
Date: Wed, 08 Jul 2026 00:41:27 +0000
Message-ID: <539422.patch.886013209767@nixpkgs.nixlore.dev>
In-Reply-To: <539422@nixpkgs.nixlore.dev>
References: <539422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539422/commits/886013209767f2f196cfccd35adf7d2488ccf0a2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/serfdom/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/serfdom/package.nix b/pkgs/by-name/se/serfdom/package.nix
index ce703cbe35b0..bef0a0357600 100644
--- a/pkgs/by-name/se/serfdom/package.nix
+++ b/pkgs/by-name/se/serfdom/package.nix
@@ -6,17 +6,17 @@
 
 buildGoModule rec {
   pname = "serf";
-  version = "0.10.2";
+  version = "0.11.0";
   rev = "a2bba5676d6e37953715ea10e583843793a0c507";
 
   src = fetchFromGitHub {
     owner = "hashicorp";
     repo = "serf";
     rev = "v${version}";
-    sha256 = "sha256-8kMQu3UYGihlYW7rdh1IkvRR/FgFK/N+iay0y6qOOWE=";
+    sha256 = "sha256-zgcMZJkcQgYLiZolN57bIAM8WdR5AccKR9To67TT/sI=";
   };
 
-  vendorHash = "sha256-aNAbE8yFp8HUgdRtt/3eVz4VAaqSTPB4XKKLl1o7YRc=";
+  vendorHash = "sha256-8QnGF5RVN32Q/R9m32BM6LGxqCRajV+5C+HKw4WuVE0=";
 
   subPackages = [ "cmd/serf" ];
 
