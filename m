From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bash: update hash following upstream re-release
Date: Fri, 01 Aug 2025 06:07:43 +0000
Message-ID: <430036.patch.33a086ac0385@nixpkgs.nixlore.dev>
In-Reply-To: <430036@nixpkgs.nixlore.dev>
References: <430036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430036/commits/33a086ac03856a49abfdd35e800dc28ce8410e97
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/NixOS/nixpkgs/pull/427862#issuecomment-3141489866
we found out that `bash` did a re-release to regenerate `.gmo` files.
Let's update the hash.

Closes: https://github.com/NixOS/nixpkgs/issues/429953
---
 pkgs/shells/bash/5.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
index 70a615951c3e..424769a4a5c1 100644
--- a/pkgs/shells/bash/5.nix
+++ b/pkgs/shells/bash/5.nix
@@ -36,7 +36,7 @@ lib.warnIf (withDocs != null)
 
     src = fetchurl {
       url = "mirror://gnu/bash/bash-${lib.removeSuffix patch_suffix version}.tar.gz";
-      hash = "sha256-Yt1JxEw5ntGz9/cx6Hp4IzTYNPCOCYo18sh1R9Xbsmk=";
+      hash = "sha256-DVzYaWX4aaJs9k9Lcb57lvkKO6iz104n6OnZ1VUPMbo=";
     };
 
     hardeningDisable = [
