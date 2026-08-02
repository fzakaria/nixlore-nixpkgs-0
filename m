From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/17] uptime-kuma: Enable strictDeps and __structuredAttrs
Date: Sun, 02 Aug 2026 03:06:58 +0000
Message-ID: <548300.patch.28cea1b44867@nixpkgs.nixlore.dev>
In-Reply-To: <548300@nixpkgs.nixlore.dev>
References: <548300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548300/commits/28cea1b44867dd8020874a7fbfb652385b898848
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/up/uptime-kuma/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/up/uptime-kuma/package.nix b/pkgs/by-name/up/uptime-kuma/package.nix
index b13caedcc4dc..73825ba94d00 100644
--- a/pkgs/by-name/up/uptime-kuma/package.nix
+++ b/pkgs/by-name/up/uptime-kuma/package.nix
@@ -11,6 +11,9 @@ buildNpmPackage (finalAttrs: {
   pname = "uptime-kuma";
   version = "2.5.0";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "louislam";
     repo = "uptime-kuma";
