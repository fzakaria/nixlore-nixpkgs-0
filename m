From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] thedesk: mark as insecure due to vendored EOL Electron
Date: Fri, 14 Aug 2026 19:53:45 +0000
Message-ID: <552746.patch.806da2b5c853@nixpkgs.nixlore.dev>
In-Reply-To: <552746@nixpkgs.nixlore.dev>
References: <552746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552746/commits/806da2b5c853645c673cbb0dbbcb5db081fa18a7
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Viewed by opening the application
---
 pkgs/by-name/th/thedesk/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/th/thedesk/package.nix b/pkgs/by-name/th/thedesk/package.nix
index 0a0a25024fe0..3650673de92a 100644
--- a/pkgs/by-name/th/thedesk/package.nix
+++ b/pkgs/by-name/th/thedesk/package.nix
@@ -67,5 +67,8 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = [ ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "thedesk";
+    knownVulnerabilities = [
+      "Electron version 37 is EOL"
+    ];
   };
 })
