From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnujump: move icon to spec-compliant location
Date: Tue, 10 Mar 2026 01:12:02 +0000
Message-ID: <498411.patch.b17007e445fd@nixpkgs.nixlore.dev>
In-Reply-To: <498411@nixpkgs.nixlore.dev>
References: <498411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498411/commits/b17007e445fd54550cd225588f8d437a7f387f7b
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnujump/gnujump.png | Bin 0 -> 447 bytes
 pkgs/by-name/gn/gnujump/gnujump.xpm |  64 ----------------------------
 pkgs/by-name/gn/gnujump/package.nix |   2 +-
 3 files changed, 1 insertion(+), 65 deletions(-)
 create mode 100644 pkgs/by-name/gn/gnujump/gnujump.png
 delete mode 100644 pkgs/by-name/gn/gnujump/gnujump.xpm

diff --git a/pkgs/by-name/gn/gnujump/gnujump.png b/pkgs/by-name/gn/gnujump/gnujump.png
new file mode 100644
index 0000000000000000000000000000000000000000..3a6b6c0ed121e23480c5dea48df54f256bfe35bd
GIT binary patch
literal 447
zcmeAS@N?(olHy`uVBq!ia0y~yU{C;I4rT@h2A3sW$3UE9k04(LhAK4%hK3dfhF=T}
z3=J<B7)lKo7+xhXFj&oCU=S~uvn$Ysfq}s<z$e6&0SsO;F#Kd-_<w1}e+GvCw^#qa
zwfg_VUH>o5{C|1o|J!T+pJ@93^zi?aP5+-B`TzVl!+(a03=A(A7#Qw?ZTQW=aFl`J
zJp;oXh9s7GCm9$R7)yfuf*Bm1-AH3#VEF9m;uunKD`|ldgNU10gjkD#Kn?G~W3lh*
zFRE^sbauO3tCq~1??2`;?J-yQ>?YB+@b!mD!b`8H_*W<fd^i}K70>x3`3p;c=mJ)*
zjq9Bb^RVq-vuD?pW0^g6f!+!KloJfsEXc00|5nShPxB5}V`|A0<>T8~PIk}nw%PJs
zkws}i*k9j*t<$O*1yz~ClGkWAy=j&$FxuJ`et2r0gmt>;^S~Za!!uJEm6@Jd$@l*j
zseJTc-OX)(KJc6D56R1Tc;j=Z#Q#kTe$=GIwC~hQ-LOHtXOgve<b*%c_0x-6g^DUC
tXaCNBux9S+NX~^N>zaIf7H(Yehw0=Iff+pVSC@hU*VEO{Wt~$(69CxxxzGRr

literal 0
HcmV?d00001

diff --git a/pkgs/by-name/gn/gnujump/gnujump.xpm b/pkgs/by-name/gn/gnujump/gnujump.xpm
deleted file mode 100644
index d8b6bcb4c8cb..000000000000
--- a/pkgs/by-name/gn/gnujump/gnujump.xpm
+++ /dev/null
@@ -1,64 +0,0 @@
-/* XPM */
-static char *gnujump[] = {
-/* columns rows colors chars-per-pixel */
-"32 32 26 1 ",
-"  c black",
-". c #D10000",
-"X c #E80000",
-"o c #E90000",
-"O c #F90000",
-"+ c red",
-"@ c #00C500",
-"# c #00DC00",
-"$ c #00DD00",
-"% c #00EF00",
-"& c #00FA00",
-"* c #00FB00",
-"= c green",
-"- c #FFC882",
-"; c #FFC982",
-": c #FFD298",
-"> c #FFD299",
-", c #FFD399",
-"< c #FFDAAB",
-"1 c #FFDBAB",
-"2 c #FFDBAC",
-"3 c #FFE1BA",
-"4 c #FFE5C3",
-"5 c #FFE5C4",
-"6 c #FFE7C7",
-"7 c None",
-/* pixels */
-"77777777777777777777777777777777",
-"77777777777777777777777777777777",
-"7777777777777     77777777777777",
-"77777777777         777777777777",
-"7777777777           77777777777",
-"777777777             7777777777",
-"777777777       ;;;-- 7777777777",
-"77777777      ::>>,>1: 777777777",
-"77777777     :<1<1:>2: 777777777",
-"77777777    :1331:  :: 7777 7777",
-"77777777   :<3431:  :, 777 o 777",
-"777  777  ->236531>:2: 77 oo 777",
-"77 .o  77 -,145443<1, 77 oOo 777",
-"77 .ooo 7 -:13333312: 7 oOo 7777",
-"777 oOOo   :,11<<<::   oOOo 7777",
-"7777 XOOooo  :::>:  XooO+Oo 7777",
-"77777 oOOOOoo     ooOOO+Oo 77777",
-"777777 oOO+OOoooooOO++OOo 777777",
-"7777777 XoOOOOOOOOOOOOoo 7777777",
-"77777777  oooooooooooo  77777777",
-"7777777777            7777777777",
-"777777777 @@@@@@@@@@@@   7777777",
-"77777777 #######$$##$#### 777777",
-"7777777 #%%%%%%%%%%%%%%%%# 77777",
-"7777777 #%*&*&*%%%%%%*&*%# 77777",
-"777777 #%*=**%%#####$%%&*%# 7777",
-"777777 #%&*%%##      ##%&%# 7777",
-"77777 #%*%%##  777777  #%%# 7777",
-"77777 #%%#$   777777777 #%%# 777",
-"7777 @%##   777777777777 #%# 777",
-"7777 ##  7777777777777777 $# 777",
-"77777  7777777777777777777  7777"
-};
diff --git a/pkgs/by-name/gn/gnujump/package.nix b/pkgs/by-name/gn/gnujump/package.nix
index 34b4522f06cf..3a03a65a3826 100644
--- a/pkgs/by-name/gn/gnujump/package.nix
+++ b/pkgs/by-name/gn/gnujump/package.nix
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postInstall = ''
-    install -Dm644 ${./gnujump.xpm} $out/share/pixmaps/gnujump.xpm
+    install -Dm644 ${./gnujump.png} $out/share/icons/hicolor/32x32/apps/gnujump.png
   '';
 
   meta = {
