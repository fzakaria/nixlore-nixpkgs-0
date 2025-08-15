From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 2.5.3 -> 2.6.2
Date: Fri, 15 Aug 2025 01:51:12 +0000
Message-ID: <426186.c3190384128@nixpkgs.nixlore.dev>
In-Reply-To: <426186@nixpkgs.nixlore.dev>
References: <426186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426186#issuecomment-3190384128
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New release `2.6.2` <https://github.com/netdata/netdata/releases/tag/v2.6.2>. Sorry, I was on vacation and couldn't test. I currently don't have internet at home, so this makes it challenging for me to test.

---

**Edit**
```patch
diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
index f03b6cd7049f..13a6f4da8455 100644
--- a/pkgs/tools/system/netdata/default.nix
+++ b/pkgs/tools/system/netdata/default.nix
@@ -58,14 +58,14 @@
   withSystemdUnits ? (stdenv.hostPlatform.isLinux),
 }:
 stdenv.mkDerivation (finalAttrs: {
-  version = "2.6.1";
+  version = "2.6.2";
   pname = "netdata";
 
   src = fetchFromGitHub {
     owner = "netdata";
     repo = "netdata";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-y4mvLRxm8QKaRh+oHzPKwpU8WiXSPctBZ9xETpUorIY=";
+    hash = "sha256-XtU+oGynAnpwWTinwXVjtRYsTwIyAhkiRqY9CaOo7B0=";
     fetchSubmodules = true;
   };
 ```
