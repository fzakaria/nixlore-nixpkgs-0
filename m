From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] headplane-agent: 0.6.1 -> 0.6.2
Date: Tue, 28 Apr 2026 15:57:30 +0000
Message-ID: <514451.patch.90d936c5a345@nixpkgs.nixlore.dev>
In-Reply-To: <514451@nixpkgs.nixlore.dev>
References: <514451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514451/commits/90d936c5a345183c46922a8f42fb7fbf97dab118
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/headplane-agent/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/he/headplane-agent/package.nix b/pkgs/by-name/he/headplane-agent/package.nix
index a645d2e576f8..d821e5b94218 100644
--- a/pkgs/by-name/he/headplane-agent/package.nix
+++ b/pkgs/by-name/he/headplane-agent/package.nix
@@ -7,13 +7,13 @@ buildGoModule (finalAttrs: {
   pname = "headplane-agent";
   __structuredAttrs = true;
   # Note, if you are upgrading this, you should upgrade headplane at the same time
-  version = "0.6.1";
+  version = "0.6.2";
 
   src = fetchFromGitHub {
     owner = "tale";
     repo = "headplane";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hsrnmEwKXJlPjV4aIfmS6GAE414ArVRGoPPpZGmV0x4=";
+    hash = "sha256-2C/Pn2M2aHADtoljSFg9hz6xOaZp6IRI77jjy+LDAgw=";
   };
 
   vendorHash = "sha256-MvrqKMD+A+qBZmzQv+T9920U5uJop+pjfJpZdm2ZqEA=";
