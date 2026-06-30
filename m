From: "nyanloutre" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] servarr-ffmpeg: align config flags on upstream
Date: Tue, 30 Jun 2026 09:52:17 +0000
Message-ID: <536979.patch.d3ad7cb894c3@nixpkgs.nixlore.dev>
In-Reply-To: <536979@nixpkgs.nixlore.dev>
References: <536979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536979/commits/d3ad7cb894c354127b5e85e3339a4e530a9d6fbe
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 743719421e530e5ad054f74701ecd902fdf28f36)
---
 pkgs/by-name/se/servarr-ffmpeg/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/se/servarr-ffmpeg/package.nix b/pkgs/by-name/se/servarr-ffmpeg/package.nix
index 0692c8a38bc2..023bfab478a0 100644
--- a/pkgs/by-name/se/servarr-ffmpeg/package.nix
+++ b/pkgs/by-name/se/servarr-ffmpeg/package.nix
@@ -38,6 +38,8 @@ in
   withCudaLLVM = false;
   withCuvid = false;
   withDrm = false;
+  withGmp = false;
+  withNetwork = false;
   withNvcodec = false;
   withFontconfig = false;
   withFreetype = false;
