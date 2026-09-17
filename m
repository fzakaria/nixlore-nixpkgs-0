From: "kataokatsuki" <kataokatsuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bash: 5.3p15 -> 5.3p20
Date: Thu, 17 Sep 2026 11:48:28 +0000
Message-ID: <564188.patch.802aba37108a@nixpkgs.nixlore.dev>
In-Reply-To: <564188@nixpkgs.nixlore.dev>
References: <564188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564188/commits/802aba37108aa8ae8ed025347d16d9bdfc01f6ea
X-GitHub-Login: kataokatsuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/bash/bash-5.3-patches.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/shells/bash/bash-5.3-patches.nix b/pkgs/shells/bash/bash-5.3-patches.nix
index 4c16a6791d68..d25b2f0485ae 100644
--- a/pkgs/shells/bash/bash-5.3-patches.nix
+++ b/pkgs/shells/bash/bash-5.3-patches.nix
@@ -16,4 +16,9 @@ patch: [
   (patch "013" "007jg69286wam4lqd6ab5gs6zl4k3r29fill251by93yjvd9qbq4")
   (patch "014" "0v398i0s7i5qrz85nfhdkxwcd6baagcclgbqb3ihg1fk06s60hxx")
   (patch "015" "0vpl2h85i3gifnymc5f050mgxckyka9pwsgdgrvgc9zwwbp9rdsm")
+  (patch "016" "0rzp3vrlp4nvgk8ibvyiwazjgmg46531qgzzs0scn93xdck9p8ly")
+  (patch "017" "1hyin1sl67bql9hp0w7d2yv54lbfiy5hyhaj42kqqmf18mxr4fs4")
+  (patch "018" "15y61brhry86j8lcfaic2m39bjnixqp8v6jy17bxfh83qmv5swdf")
+  (patch "019" "0gafpi6g1dv7abhpzhbd9kp8cbhfjf54661rhfixwmq09lg5hp52")
+  (patch "020" "15i8adfybnjhj7181db2nafnl6v693ivnrwvdlla4ahjm79pw8fz")
 ]
