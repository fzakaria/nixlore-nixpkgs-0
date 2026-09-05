From: "Boosted-Bonobo" <243080157+Boosted-Bonobo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] tribler: mark as broken
Date: Sat, 05 Sep 2026 16:06:11 +0000
Message-ID: <560248.patch.9ccbe401e0bc@nixpkgs.nixlore.dev>
In-Reply-To: <560248@nixpkgs.nixlore.dev>
References: <560248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560248/commits/9ccbe401e0bc7139757af8a863be6bc34923df91
X-GitHub-Login: Boosted-Bonobo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tribler/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/tr/tribler/package.nix b/pkgs/by-name/tr/tribler/package.nix
index ff2e02ffdeec..5d4c48668e34 100644
--- a/pkgs/by-name/tr/tribler/package.nix
+++ b/pkgs/by-name/tr/tribler/package.nix
@@ -153,5 +153,6 @@ python3.pkgs.buildPythonApplication {
     ];
     mainProgram = "tribler";
     platforms = lib.platforms.linux;
+    broken = true; # https://github.com/Tribler/tribler/issues/9108
   };
 }
