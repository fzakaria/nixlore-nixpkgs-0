From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-postfix-exporter: 0.20.4 -> 0.21.3
Date: Mon, 05 Oct 2026 08:33:02 +0000
Message-ID: <570429.patch.c38dc2cf868f@nixpkgs.nixlore.dev>
In-Reply-To: <570429@nixpkgs.nixlore.dev>
References: <570429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570429/commits/c38dc2cf868ff70121a383744ba69a3044e4ce71
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-postfix-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-postfix-exporter/package.nix b/pkgs/by-name/pr/prometheus-postfix-exporter/package.nix
index dad42d896ca1..98ac34dac957 100644
--- a/pkgs/by-name/pr/prometheus-postfix-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-postfix-exporter/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule rec {
   pname = "postfix_exporter";
-  version = "0.20.4";
+  version = "0.21.3";
 
   src = fetchFromGitHub {
     owner = "Hsn723";
     repo = "postfix_exporter";
     tag = "v${version}";
-    sha256 = "sha256-LCjTw5nL8xP6ODwVJxj4Zg99CiFvqbzjb931fmhtk0M=";
+    sha256 = "sha256-lolE4JZYAHjsM4nR/4cX6aXzujT5w464/ndFE2jZejc=";
   };
 
-  vendorHash = "sha256-6lqUygsV1pPGKN9SOZIouPVSZWuSOlPhqFbm16HfzGk=";
+  vendorHash = "sha256-05YLnIZTk8m58Yp0bsv6a6KTtuFrfJix9k8OTCtoN/Y=";
 
   ldflags = [
     "-s"
