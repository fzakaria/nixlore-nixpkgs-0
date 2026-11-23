From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] kuyen-icons: enable structuredAttrs and strictDeps
Date: Mon, 23 Nov 2026 21:25:32 +0000
Message-ID: <592270.patch.6d108a7d3561@nixpkgs.nixlore.dev>
In-Reply-To: <592270@nixpkgs.nixlore.dev>
References: <592270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592270/commits/6d108a7d3561aac5db340c9f30a34ef8529801f8
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.2-Sol)
---
 pkgs/by-name/ku/kuyen-icons/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ku/kuyen-icons/package.nix b/pkgs/by-name/ku/kuyen-icons/package.nix
index 9b753777d182..83122c419a86 100644
--- a/pkgs/by-name/ku/kuyen-icons/package.nix
+++ b/pkgs/by-name/ku/kuyen-icons/package.nix
@@ -6,6 +6,9 @@
 }:
 
 stdenvNoCC.mkDerivation {
+  __structuredAttrs = true;
+  strictDeps = true;
+
   pname = "kuyen-icons";
   version = "2.0"; # https://www.opendesktop.org/p/1290492/
 
