From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] xcaddy: add stepbrobd to maintainers
Date: Thu, 01 Oct 2026 21:17:14 +0000
Message-ID: <569183.patch.3cab97006ce4@nixpkgs.nixlore.dev>
In-Reply-To: <569183@nixpkgs.nixlore.dev>
References: <569183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569183/commits/3cab97006ce4e4860a59961ebcd92b39034040a2
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xc/xcaddy/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/xc/xcaddy/package.nix b/pkgs/by-name/xc/xcaddy/package.nix
index ae92e2b86dab..2bbe2ff01cec 100644
--- a/pkgs/by-name/xc/xcaddy/package.nix
+++ b/pkgs/by-name/xc/xcaddy/package.nix
@@ -35,5 +35,6 @@ buildGoModule (finalAttrs: {
     description = "Build Caddy with plugins";
     mainProgram = "xcaddy";
     license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.stepbrobd ];
   };
 })
