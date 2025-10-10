From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lazyssh: 0.2.1 -> 0.3.0
Date: Fri, 10 Oct 2025 08:50:38 +0000
Message-ID: <450618.patch.d4ff61a8d194@nixpkgs.nixlore.dev>
In-Reply-To: <450618@nixpkgs.nixlore.dev>
References: <450618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450618/commits/d4ff61a8d194e8f1c98597d40188c69658cb87d9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lazyssh/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/la/lazyssh/package.nix b/pkgs/by-name/la/lazyssh/package.nix
index f27a88834072..3496649c6f72 100644
--- a/pkgs/by-name/la/lazyssh/package.nix
+++ b/pkgs/by-name/la/lazyssh/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "lazyssh";
-  version = "0.2.1";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "Adembc";
     repo = "lazyssh";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-g+arg/fB8YUmMtgVv5dmaYvj0uI1OeFngrHJAcKJkLU=";
+    hash = "sha256-6halWoLu9Vp6XU57wAQXaWBwKzqpnyoxJORzCbyeU5Q=";
   };
 
   vendorHash = "sha256-OMlpqe7FJDqgppxt4t8lJ1KnXICOh6MXVXoKkYJ74Ks=";
