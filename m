From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafana-loki: 3.7.9 -> 3.7.10
Date: Mon, 16 Nov 2026 03:16:43 +0000
Message-ID: <588869.patch.9b43cd06d014@nixpkgs.nixlore.dev>
In-Reply-To: <588869@nixpkgs.nixlore.dev>
References: <588869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588869/commits/9b43cd06d0142cb111c5636e2da9e0bb0aefae46
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grafana-loki/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/grafana-loki/package.nix b/pkgs/by-name/gr/grafana-loki/package.nix
index cadd3aa92722..ebf200edf737 100644
--- a/pkgs/by-name/gr/grafana-loki/package.nix
+++ b/pkgs/by-name/gr/grafana-loki/package.nix
@@ -9,14 +9,14 @@
 }:
 
 buildGoModule (finalAttrs: {
-  version = "3.7.9";
+  version = "3.7.10";
   pname = "grafana-loki";
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "loki";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-47zCi1qY3/IHLaSd02Br/SDclHQFLqv2OAusxbYPftk=";
+    hash = "sha256-hEzhXFejqJbDdQ5OyV2U2wqQyAm8IovbCoSMzumTeio=";
   };
 
   vendorHash = null;
