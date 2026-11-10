From: "Dhanush Shetty" <154754292+dhanush0x96c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oh-my-posh: 30.9.0 -> 32.0.0
Date: Tue, 10 Nov 2026 20:48:19 +0000
Message-ID: <586385.patch.87cdf501e96c@nixpkgs.nixlore.dev>
In-Reply-To: <586385@nixpkgs.nixlore.dev>
References: <586385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586385/commits/87cdf501e96c686dc75423fc028073a8d5c4bd2a
X-GitHub-Login: dhanush0x96c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oh/oh-my-posh/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/oh/oh-my-posh/package.nix b/pkgs/by-name/oh/oh-my-posh/package.nix
index 6ebbdcad3b22..15b5d695115c 100644
--- a/pkgs/by-name/oh/oh-my-posh/package.nix
+++ b/pkgs/by-name/oh/oh-my-posh/package.nix
@@ -7,16 +7,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "oh-my-posh";
-  version = "30.9.0";
+  version = "32.0.0";
 
   src = fetchFromGitHub {
     owner = "jandedobbeleer";
     repo = "oh-my-posh";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IuvK0hwXiGmkjRiLYeayqTQkZqziW03nfykMIfHeQHI=";
+    hash = "sha256-pj9HKXEhp6uKpC1LxrN7XEczpy6A/5U1S88+VTm6qLQ=";
   };
 
-  vendorHash = "sha256-qH8ftZyeyTTwqHYalDT+OHZ0/fjH6AWXvKroPXYcYyc=";
+  vendorHash = "sha256-Hf1k+x0BGZBmsOTS0fFjNC8kmWNQpmK497UUJlaupIA=";
 
   sourceRoot = "${finalAttrs.src.name}/src";
 
