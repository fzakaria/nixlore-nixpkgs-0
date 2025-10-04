From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdash: init at 0-unstable-2023-06-24
Date: Sat, 04 Oct 2025 20:45:54 +0000
Message-ID: <427542.c3368529702@nixpkgs.nixlore.dev>
In-Reply-To: <427542@nixpkgs.nixlore.dev>
References: <427542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427542#issuecomment-3368529702
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pretty cool!

https://github.com/user-attachments/assets/6f6ee140-37f7-40e7-b1f3-4a1bbaf98db5

The homepage should just link to the sourceforge page, not any particular branch.
```diff
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Maze-based puzzle video game, a clone of the original Boulder Dash";
-    homepage = "https://bitbucket.org/czirkoszoltan/gdash/src/master/";
+    homepage = "https://bitbucket.org/czirkoszoltan/gdash";
     changelog = "https://bitbucket.org/czirkoszoltan/gdash/src/master/ChangeLog";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.kupac ];

```
