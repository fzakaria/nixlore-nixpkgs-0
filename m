From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_.git-blame-ignore-revs:_add_treewides_by_=C3=A9clai?= =?utf-8?q?revoyant?=
Date: Fri, 12 Sep 2025 14:35:56 +0000
Message-ID: <442392.patch.ec72c46b04fa@nixpkgs.nixlore.dev>
In-Reply-To: <442392@nixpkgs.nixlore.dev>
References: <442392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442392/commits/ec72c46b04fadad763e6ed84000212785f401d7d
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .git-blame-ignore-revs | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
index 441b55cf6ebe..fe9d94577685 100644
--- a/.git-blame-ignore-revs
+++ b/.git-blame-ignore-revs
@@ -292,3 +292,28 @@ b1c5cd3e794cdf89daa5e4f0086274a416a1cded
 #nixos/nextcloud: remove with lib usage
 b6088b0d8e13e8d18464d78935f0130052784658
 f7611cad5154a9096faa26d156a4079577bfae17
+
+# treewides by éclairevoyant
+# identified with comm -23 <(git log --author=éclairevoyant --grep=treewide: --oneline --no-abbrev | awk '{ print $1 }' | sort | uniq) <(cat .git-blame-ignore-revs | sort | uniq)
+0926bdbf983a739fe16deb5e54089d27b731d9d4
+0e5c272e42d223ff7a82ace92a11b17fd92aace9
+0f4860c3cc227888ffc115756b44bda7dbd78cff
+243e565d757dc19bcf3990cc468ce952e2d5cd86
+2966d46fe2d7a6b3f27aee2b341fe64b57a74863
+2e0f6749768251f4ce1eded431b4430eb3505503
+4f74d5e6d413b9599f90f91771fb58bb757d3663
+50d5bc7b2d7ee10d56f93af4871a789422c1965d
+5a529abc5bbf01e63c03f6398dc43dfad9bdadcd
+730527ca7a9f0ae586325663497b014f1dd21a33
+7d8742da87c1b06cd6db5eba1fe5a2cf8a7b2568
+938253e0f8d5c98c4515a10cc388239cc1431db8
+96031e8dd4abbd9625d1ad1ab00a8a1c050ce853
+9a435111dbb766992faa116514fa1a683daef56f
+9f038dd68294c89922832b7e1bc0355a3e2b8e92
+aeee4fc133c2e2f4d0d88bb3c6ff9f1947f4d697
+b73a0183a2eda73f549ef9b8af8c4e12c97c0eab
+c05c203df716f444fa075e121bb9cf362b694db0
+d1bbebda769547228201fc81163c15f059cfd451
+e273bc80a5225d08fa20c97fc872a2b1449b8feb
+e8d7ce1b47bffafd2f97a17eee8664fca704d94a
+f6306c0961997917ff151c318f770059a168aee5
