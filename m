From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tlsx: add __structuredAttrs
Date: Sun, 23 Aug 2026 09:13:42 +0000
Message-ID: <555686.patch.8de64eabc6db@nixpkgs.nixlore.dev>
In-Reply-To: <555686@nixpkgs.nixlore.dev>
References: <555686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555686/commits/8de64eabc6db7797e2b7aa03f619e6623df437b7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tl/tlsx/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/tl/tlsx/package.nix b/pkgs/by-name/tl/tlsx/package.nix
index 10fd657a3cbc..2aafbca580e2 100644
--- a/pkgs/by-name/tl/tlsx/package.nix
+++ b/pkgs/by-name/tl/tlsx/package.nix
@@ -11,6 +11,8 @@ buildGoModule (finalAttrs: {
   pname = "tlsx";
   version = "1.3.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "projectdiscovery";
     repo = "tlsx";
