From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] unsure: Enable strict dependencies
Date: Sat, 24 Oct 2026 19:15:14 +0000
Message-ID: <578447.patch.1084e1e5fbbe@nixpkgs.nixlore.dev>
In-Reply-To: <578447@nixpkgs.nixlore.dev>
References: <578447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578447/commits/1084e1e5fbbec651ae6f79e7e30107fde7f348e1
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unsure/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/un/unsure/package.nix b/pkgs/by-name/un/unsure/package.nix
index 9dfac7acd784..8a2a8f28e6d7 100644
--- a/pkgs/by-name/un/unsure/package.nix
+++ b/pkgs/by-name/un/unsure/package.nix
@@ -13,6 +13,8 @@ buildDartApplication rec {
   pname = "unsure";
   version = "0.4.0-unstable-2025-04-15";
 
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "filiph";
     repo = "unsure";
