From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] clion: add CVE-2026-114938 to knownVulnerabilities
Date: Thu, 26 Nov 2026 13:34:25 +0000
Message-ID: <593635.patch.cd90a8141bf2@nixpkgs.nixlore.dev>
In-Reply-To: <593635@nixpkgs.nixlore.dev>
References: <593635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593635/commits/cd90a8141bf278b1cf6015b72bb0a92778221734
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 88f6572daca0520dc0e222fc69a6b90bd86a3b02)
---
 pkgs/by-name/cl/clion/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/cl/clion/package.nix b/pkgs/by-name/cl/clion/package.nix
index c3955349a78d..5b89601ba3d5 100644
--- a/pkgs/by-name/cl/clion/package.nix
+++ b/pkgs/by-name/cl/clion/package.nix
@@ -74,6 +74,8 @@ in
     knownVulnerabilities = [
       # Fixed in 2026.3.0.1
       "CVE-2026-111497; see https://github.com/NixOS/nixpkgs/issues/590447"
+      # Fixed in 2026.3.0.2
+      "CVE-2026-114938; see https://github.com/NixOS/nixpkgs/issues/590447"
     ];
   };
 }).overrideAttrs
