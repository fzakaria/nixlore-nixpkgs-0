From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] parca-debuginfo: add `brancz`/`metalmatze` as maintainers, remove `jnsgruk`
Date: Tue, 02 Sep 2025 10:50:13 +0000
Message-ID: <439507.patch.1cabcf798da3@nixpkgs.nixlore.dev>
In-Reply-To: <439507@nixpkgs.nixlore.dev>
References: <439507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439507/commits/1cabcf798da35cb729aaa60bbdd8e2fb08fb98f2
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/parca-debuginfo/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/parca-debuginfo/package.nix b/pkgs/by-name/pa/parca-debuginfo/package.nix
index 3b54ae93e021..ca69726aae46 100644
--- a/pkgs/by-name/pa/parca-debuginfo/package.nix
+++ b/pkgs/by-name/pa/parca-debuginfo/package.nix
@@ -27,7 +27,10 @@ buildGoModule rec {
     changelog = "https://github.com/parca-dev/parca-debuginfo/releases/tag/v${version}";
     homepage = "https://github.com/parca-dev/parca-debuginfo";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ jnsgruk ];
+    maintainers = with lib.maintainers; [
+      brancz
+      metalmatze
+    ];
     platforms = lib.platforms.unix;
     mainProgram = "parca-debuginfo";
   };
