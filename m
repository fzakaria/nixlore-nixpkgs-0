From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wrtag: 0.33.0 -> 0.34.0
Date: Tue, 10 Nov 2026 05:39:37 +0000
Message-ID: <585927.patch.27a69b717332@nixpkgs.nixlore.dev>
In-Reply-To: <585927@nixpkgs.nixlore.dev>
References: <585927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585927/commits/27a69b717332993b9197f35a48e01f61981deafa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wr/wrtag/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wr/wrtag/package.nix b/pkgs/by-name/wr/wrtag/package.nix
index 34a591eb4474..918c3a364506 100644
--- a/pkgs/by-name/wr/wrtag/package.nix
+++ b/pkgs/by-name/wr/wrtag/package.nix
@@ -8,16 +8,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "wrtag";
-  version = "0.33.0";
+  version = "0.34.0";
 
   src = fetchFromGitHub {
     owner = "sentriz";
     repo = "wrtag";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-M+HzGCcTWObLwE5W5cSDUTiIy8eCjw+AsIjOIeL9vrQ=";
+    hash = "sha256-v4F1N5Q3UuD6YwwO1aSpdKgozecgstIXF2leRfFm/2U=";
   };
 
-  vendorHash = "sha256-nXEWwXfX/6Op7P7Aj3B4wzKAWBcPxx7utB5LxePWSVg=";
+  vendorHash = "sha256-EchVZbdpXXJ4D+5PxwkdEHVoAQOVzn7qGbSEQmNjrvQ=";
 
   nativeBuildInputs = [ installShellFiles ];
 
