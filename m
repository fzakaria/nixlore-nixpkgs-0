From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] clion: add CVE-2026-114938 to knownVulnerabilities
Date: Wed, 25 Nov 2026 13:20:56 +0000
Message-ID: <593063.patch.88f6572daca0@nixpkgs.nixlore.dev>
In-Reply-To: <593063@nixpkgs.nixlore.dev>
References: <593063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593063/commits/88f6572daca0520dc0e222fc69a6b90bd86a3b02
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
