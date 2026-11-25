From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] rider: add CVE-2026-114938 to knownVulnerabilities
Date: Wed, 25 Nov 2026 13:20:57 +0000
Message-ID: <593063.patch.cd53111f8c76@nixpkgs.nixlore.dev>
In-Reply-To: <593063@nixpkgs.nixlore.dev>
References: <593063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593063/commits/cd53111f8c76b599a3f9da64142e7890829eaab7
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rider/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ri/rider/package.nix b/pkgs/by-name/ri/rider/package.nix
index 7f8d66784116..61c922a838fb 100644
--- a/pkgs/by-name/ri/rider/package.nix
+++ b/pkgs/by-name/ri/rider/package.nix
@@ -92,6 +92,8 @@ in
     knownVulnerabilities = [
       # Fixed in 2026.3.0.1
       "CVE-2026-111497; see https://github.com/NixOS/nixpkgs/issues/590447"
+      # Fixed in 2026.3.0.2
+      "CVE-2026-114938; see https://github.com/NixOS/nixpkgs/issues/590447"
     ];
   };
 }).overrideAttrs
