From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/17] fastd-exporter: Enable strictDeps and __structuredAttrs
Date: Sun, 02 Aug 2026 03:06:59 +0000
Message-ID: <548300.patch.e4b20e066ad6@nixpkgs.nixlore.dev>
In-Reply-To: <548300@nixpkgs.nixlore.dev>
References: <548300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548300/commits/e4b20e066ad6e54559912c38d6a0d09ff1c7bc40
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/fa/fastd-exporter/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fa/fastd-exporter/package.nix b/pkgs/by-name/fa/fastd-exporter/package.nix
index df9a6ccfb567..1811326b1580 100644
--- a/pkgs/by-name/fa/fastd-exporter/package.nix
+++ b/pkgs/by-name/fa/fastd-exporter/package.nix
@@ -8,6 +8,9 @@ buildGoModule {
   pname = "fastd-exporter";
   version = "0-unstable-2024-04-09";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "freifunk-darmstadt";
     repo = "fastd-exporter";
