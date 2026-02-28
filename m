From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] tailscale-nginx-auth: drop phaer from maintainers
Date: Sat, 28 Feb 2026 11:06:54 +0000
Message-ID: <495164.patch.9215660f66e1@nixpkgs.nixlore.dev>
In-Reply-To: <495164@nixpkgs.nixlore.dev>
References: <495164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495164/commits/9215660f66e193bbcb2001712d94a4fe3935b8d8
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tailscale-nginx-auth/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ta/tailscale-nginx-auth/package.nix b/pkgs/by-name/ta/tailscale-nginx-auth/package.nix
index 50d5d8e577e4..bdfc03cd8a68 100644
--- a/pkgs/by-name/ta/tailscale-nginx-auth/package.nix
+++ b/pkgs/by-name/ta/tailscale-nginx-auth/package.nix
@@ -32,6 +32,6 @@ buildGoModule {
     description = "Tool that allows users to use Tailscale Whois authentication with NGINX as a reverse proxy";
     license = lib.licenses.bsd3;
     mainProgram = "tailscale.nginx-auth";
-    maintainers = with lib.maintainers; [ phaer ];
+    maintainers = [ ];
   };
 }
