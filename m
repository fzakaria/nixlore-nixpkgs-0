From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminal-notifier: 2.0.0 -> 3.1.0
Date: Fri, 25 Sep 2026 13:25:48 +0000
Message-ID: <555789.r5318195723@nixpkgs.nixlore.dev>
In-Reply-To: <555789@nixpkgs.nixlore.dev>
References: <555789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555789#pullrequestreview-5318195723
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@DimitarNestorov Version 3.1 is already out - could you perhaps amend your pull request like this to update to it?

```diff
diff --git a/pkgs/by-name/te/terminal-notifier/package.nix b/pkgs/by-name/te/terminal-notifier/package.nix
index 9f6650112ad8..cff941817160 100644
--- a/pkgs/by-name/te/terminal-notifier/package.nix
+++ b/pkgs/by-name/te/terminal-notifier/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "terminal-notifier";
-  version = "3.0.0";
+  version = "3.1.0";
 
   src = fetchFromGitHub {
     owner = "julienXX";
     repo = "terminal-notifier";
     tag = finalAttrs.version;
-    hash = "sha256-FONOQGbJYn2ixuuIv1dbO3SH580eZucI1yh8JFhTgaU=";
+    hash = "sha256-VnXGC8Yq7WoLPPMyn0MdwJ+evCk3lDoSznDF+MJI2lM=";
   };
 
   __structuredAttrs = true;
```
