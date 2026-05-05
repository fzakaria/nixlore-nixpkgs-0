From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/93] argyllcms: remove superflous usage of pname
Date: Tue, 05 May 2026 18:03:57 +0000
Message-ID: <516961.patch.a8ba662b5da6@nixpkgs.nixlore.dev>
In-Reply-To: <516961@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961/commits/a8ba662b5da6ea2b4c1ce19984317662f3a5bcc0
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/argyllcms/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/argyllcms/package.nix b/pkgs/by-name/ar/argyllcms/package.nix
index 2b04d47a936b..32599a8f74a0 100644
--- a/pkgs/by-name/ar/argyllcms/package.nix
+++ b/pkgs/by-name/ar/argyllcms/package.nix
@@ -178,7 +178,7 @@ stdenv.mkDerivation rec {
       # Expect the text in format of 'Current Version 3.0.1 (19th October 2023)'
       new_version="$(curl -s https://www.argyllcms.com/ |
           pcregrep -o1 '>Current Version ([0-9.]+) ')"
-      update-source-version ${pname} "$new_version"
+      update-source-version argyllcms "$new_version"
     '';
   };
 
