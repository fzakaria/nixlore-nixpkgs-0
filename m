From: =?utf-8?q?Svend_Haugaard_S=C3=B8rensen?= <shs@demosophia.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add isomorph70
Date: Mon, 16 Mar 2026 19:22:58 +0000
Message-ID: <500488.patch.ac99bd06dcf3@nixpkgs.nixlore.dev>
In-Reply-To: <500488@nixpkgs.nixlore.dev>
References: <500488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500488/commits/ac99bd06dcf3324965b647152d9f60d2b153947d
X-GitHub-Login: Isomorph70
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 1492 +++++++++++++++----------------
 1 file changed, 746 insertions(+), 746 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e8130368f31e..7608be32d3f3 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1,64 +1,64 @@
 /*
-List of active NixOS maintainers.
- ```nix
- handle = {
-   # Required
-   name = "Your name";
-   github = "GithubUsername";
-   githubId = your-github-id;
+  List of active NixOS maintainers.
+   ```nix
+   handle = {
+     # Required
+     name = "Your name";
+     github = "GithubUsername";
+     githubId = your-github-id;
 
-   # Optional
-   email = "address@example.org";
-   matrix = "@user:example.org";
-   keys = [ { fingerprint = "AAAA BBBB CCCC DDDD EEEE  FFFF 0000 1111 2222 3333"; } ];
- };
- ```
+     # Optional
+     email = "address@example.org";
+     matrix = "@user:example.org";
+     keys = [ { fingerprint = "AAAA BBBB CCCC DDDD EEEE  FFFF 0000 1111 2222 3333"; } ];
+   };
+   ```
 
- where
+   where
 
- - `handle` is the handle you are going to use in nixpkgs expressions,
- - `name` is a name that people would know and recognize you by,
- - `github` is your GitHub handle (as it appears in the URL of your profile page, `https://github.com/<userhandle>`),
- - `githubId` is your GitHub user ID, which can be found at `https://api.github.com/users/<userhandle>`,
- - `email` is your maintainer email address,
- - `matrix` is your Matrix user ID,
- - `keys` is a list of your PGP/GPG key fingerprints.
+   - `handle` is the handle you are going to use in nixpkgs expressions,
+   - `name` is a name that people would know and recognize you by,
+   - `github` is your GitHub handle (as it appears in the URL of your profile page, `https://github.com/<userhandle>`),
+   - `githubId` is your GitHub user ID, which can be found at `https://api.github.com/users/<userhandle>`,
+   - `email` is your maintainer email address,
+   - `matrix` is your Matrix user ID,
+   - `keys` is a list of your PGP/GPG key fingerprints.
 
- Specifying a GitHub account is required, because:
- - you will get invited to the @NixOS/nixpkgs-maintainers team;
- - once you are part of the @NixOS org, you can be requested for review;
- - once you can be requested for review, CI will request you review pull requests that modify a package for which you are a maintainer.
+   Specifying a GitHub account is required, because:
+   - you will get invited to the @NixOS/nixpkgs-maintainers team;
+   - once you are part of the @NixOS org, you can be requested for review;
+   - once you can be requested for review, CI will request you review pull requests that modify a package for which you are a maintainer.
 
- `handle == github` is strongly preferred whenever `github` is an acceptable attribute name and is short and convenient.
+   `handle == github` is strongly preferred whenever `github` is an acceptable attribute name and is short and convenient.
 
- If `github` begins with a numeral, `handle` should be prefixed with an underscore.
- ```nix
- _1example = {
-   github = "1example";
- };
- ```
+   If `github` begins with a numeral, `handle` should be prefixed with an underscore.
+   ```nix
+   _1example = {
+     github = "1example";
+   };
+   ```
 
- Add PGP/GPG keys only if you actually use them to sign commits and/or mail.
+   Add PGP/GPG keys only if you actually use them to sign commits and/or mail.
 
- To get the required PGP/GPG values for a key run
- ```shell
- gpg --fingerprint <email> | head -n 2
- ```
+   To get the required PGP/GPG values for a key run
+   ```shell
+   gpg --fingerprint <email> | head -n 2
+   ```
 
- !!! Note that PGP/GPG values stored here are for informational purposes only, don't use this file as a source of truth.
+   !!! Note that PGP/GPG values stored here are for informational purposes only, don't use this file as a source of truth.
 
- More fields may be added in the future, however, in order to comply with GDPR this file should stay as minimal as possible.
+   More fields may be added in the future, however, in order to comply with GDPR this file should stay as minimal as possible.
 
- When editing this file:
-  * keep the list alphabetically sorted
-  * test the validity of the format with:
-      nix-build lib/tests/maintainers.nix
+   When editing this file:
+    * keep the list alphabetically sorted
+    * test the validity of the format with:
+        nix-build lib/tests/maintainers.nix
 
- See `./scripts/check-maintainer-github-handles.sh` for an example on how to work with this data.
+   See `./scripts/check-maintainer-github-handles.sh` for an example on how to work with this data.
 
- When adding a new maintainer, be aware of the current commit conventions
- documented at [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions)
- file located in the root of the Nixpkgs repo.
+   When adding a new maintainer, be aware of the current commit conventions
+   documented at [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions)
+   file located in the root of the Nixpkgs repo.
 */
 {
   # keep-sorted start case=no numeric=no block=yes
@@ -104,7 +104,7 @@ List of active NixOS maintainers.
     name = "Joachim Ernst";
     github = "0x4A6F";
     githubId = 9675338;
-    keys = [{fingerprint = "F466 A548 AD3F C1F1 8C88  4576 8702 7528 B006 D66D";}];
+    keys = [ { fingerprint = "F466 A548 AD3F C1F1 8C88  4576 8702 7528 B006 D66D"; } ];
   };
   _0x5a4 = {
     email = "bej86nug@hhu.de";
@@ -123,7 +123,7 @@ List of active NixOS maintainers.
     name = "Bela Stoyan";
     github = "0xbe7a";
     githubId = 6232980;
-    keys = [{fingerprint = "2536 9E86 1AA5 9EB7 4C47  B138 6510 870A 77F4 9A99";}];
+    keys = [ { fingerprint = "2536 9E86 1AA5 9EB7 4C47  B138 6510 870A 77F4 9A99"; } ];
   };
   _0xC45 = {
     email = "jason@0xc45.com";
@@ -250,7 +250,7 @@ List of active NixOS maintainers.
     github = "4r7if3x";
     githubId = 8606282;
     name = "4r7if3x";
-    keys = [{fingerprint = "013C ED4B E769 745A CFC3  0F3C F23C 2613 2266 7A12";}];
+    keys = [ { fingerprint = "013C ED4B E769 745A CFC3  0F3C F23C 2613 2266 7A12"; } ];
   };
   _6543 = {
     email = "6543@obermui.de";
@@ -258,7 +258,7 @@ List of active NixOS maintainers.
     github = "6543";
     githubId = 24977596;
     name = "6543";
-    keys = [{fingerprint = "8722 B61D 7234 1082 553B  201C B8BE 6D61 0E61 C862";}];
+    keys = [ { fingerprint = "8722 B61D 7234 1082 553B  201C B8BE 6D61 0E61 C862"; } ];
   };
   _6AA4FD = {
     email = "f6442954@gmail.com";
@@ -301,7 +301,7 @@ List of active NixOS maintainers.
     github = "999eagle";
     githubId = 1221984;
     name = "Sophie Tauchert";
-    keys = [{fingerprint = "7B59 F09E 0FE5 BC34 F032  1FB4 5270 1DE5 F5F5 1125";}];
+    keys = [ { fingerprint = "7B59 F09E 0FE5 BC34 F032  1FB4 5270 1DE5 F5F5 1125"; } ];
   };
   _9glenda = {
     email = "plan9git@proton.me";
@@ -309,7 +309,7 @@ List of active NixOS maintainers.
     github = "9glenda";
     githubId = 69043370;
     name = "9glenda";
-    keys = [{fingerprint = "DBF4 E6D0 90B8 BEA4 4BFE  1F1C 3442 4321 39B5 0691";}];
+    keys = [ { fingerprint = "DBF4 E6D0 90B8 BEA4 4BFE  1F1C 3442 4321 39B5 0691"; } ];
   };
   _9R = {
     email = "nix@9-r.net";
@@ -444,7 +444,7 @@ List of active NixOS maintainers.
     github = "wahjava";
     githubId = 2255192;
     name = "Ashish SHUKLA";
-    keys = [{fingerprint = "F682 CDCC 39DC 0FEA E116  20B6 C746 CFA9 E74F A4B0";}];
+    keys = [ { fingerprint = "F682 CDCC 39DC 0FEA E116  20B6 C746 CFA9 E74F A4B0"; } ];
   };
   abcsds = {
     email = "abcsds@gmail.com";
@@ -565,14 +565,14 @@ List of active NixOS maintainers.
     github = "Acture";
     githubId = 11632382;
     name = "Acture";
-    keys = [{fingerprint = "30D9 BFA9 6998 4393 37B1  08EC B0FE 879A 0504 3C80";}];
+    keys = [ { fingerprint = "30D9 BFA9 6998 4393 37B1  08EC B0FE 879A 0504 3C80"; } ];
   };
   acuteaangle = {
     name = "Summer Tea";
     email = "zestypurple@protonmail.com";
     github = "acuteaangle";
     githubId = 79724236;
-    keys = [{fingerprint = "46C0 9BA8 A20E 5C50 1E1E  0597 0B6D 17F7 2BC4 7F61";}];
+    keys = [ { fingerprint = "46C0 9BA8 A20E 5C50 1E1E  0597 0B6D 17F7 2BC4 7F61"; } ];
   };
   acuteenvy = {
     name = "Lena Pastwa";
@@ -581,8 +581,8 @@ List of active NixOS maintainers.
     github = "acuteenvy";
     githubId = 126529524;
     keys = [
-      {fingerprint = "D851 FA84 797F 85B9 C625  091F BEE5 EAC5 E14B AF90";}
-      {fingerprint = "CE85 54F7 B9BC AC0D D648  5661 AB5F C04C 3C94 443F";}
+      { fingerprint = "D851 FA84 797F 85B9 C625  091F BEE5 EAC5 E14B AF90"; }
+      { fingerprint = "CE85 54F7 B9BC AC0D D648  5661 AB5F C04C 3C94 443F"; }
     ];
   };
   adam-tj = {
@@ -714,7 +714,7 @@ List of active NixOS maintainers.
     github = "aduh95";
     githubId = 14309773;
     name = "Antoine du Hamel";
-    keys = [{fingerprint = "5BE8 A3F6 C8A5 C01D 106C  0AD8 20B1 A390 B168 D356";}];
+    keys = [ { fingerprint = "5BE8 A3F6 C8A5 C01D 106C  0AD8 20B1 A390 B168 D356"; } ];
   };
   aerialx = {
     email = "aaron+nixos@aaronlindsay.com";
@@ -861,7 +861,7 @@ List of active NixOS maintainers.
     matrix = "@aikoo7:matrix.org";
     github = "aikooo7";
     githubId = 79667753;
-    keys = [{fingerprint = "B0D7 2955 235F 6AB5 ACFA  1619 8C7F F5BB 1ADE F191";}];
+    keys = [ { fingerprint = "B0D7 2955 235F 6AB5 ACFA  1619 8C7F F5BB 1ADE F191"; } ];
   };
   ailsa-sun = {
     name = "Ailsa Sun";
@@ -1006,7 +1006,7 @@ List of active NixOS maintainers.
     email = "alessandro.barenghi@tuta.io";
     github = "akkesm";
     githubId = 56970006;
-    keys = [{fingerprint = "50E2 669C AB38 2F4A 5F72  1667 0D6B FC01 D45E DADD";}];
+    keys = [ { fingerprint = "50E2 669C AB38 2F4A 5F72  1667 0D6B FC01 D45E DADD"; } ];
   };
   akotro = {
     name = "Antonis Kotronakis";
@@ -1054,7 +1054,7 @@ List of active NixOS maintainers.
     github = "al3xtjames";
     githubId = 5672538;
     name = "Alex James";
-    keys = [{fingerprint = "F354 FFAB EA89 A49D 33ED  2590 4729 B829 AC5F CC72";}];
+    keys = [ { fingerprint = "F354 FFAB EA89 A49D 33ED  2590 4729 B829 AC5F CC72"; } ];
   };
   ALameLlama = {
     email = "nicholas@ciech.anow.ski";
@@ -1209,7 +1209,7 @@ List of active NixOS maintainers.
     github = "alexandrutocar";
     githubId = 65486851;
     name = "Alexandru Tocar";
-    keys = [{fingerprint = "B617 DD24 3AB0 2E3F 2E67  DBFD 1305 2A85 D7A4 2AA4";}];
+    keys = [ { fingerprint = "B617 DD24 3AB0 2E3F 2E67  DBFD 1305 2A85 D7A4 2AA4"; } ];
   };
   alexarice = {
     email = "alexrice999@hotmail.co.uk";
@@ -1274,7 +1274,7 @@ List of active NixOS maintainers.
     email = "ashpilkin@gmail.com";
     github = "alexshpilkin";
     githubId = 1010468;
-    keys = [{fingerprint = "B595 D74D 6615 C010 469F  5A13 73E9 AA11 4B3A 894B";}];
+    keys = [ { fingerprint = "B595 D74D 6615 C010 469F  5A13 73E9 AA11 4B3A 894B"; } ];
     matrix = "@alex.shpilkin:matrix.org";
     name = "Alexander Shpilkin";
   };
@@ -1290,9 +1290,9 @@ List of active NixOS maintainers.
     githubId = 24614463;
     keys = [
       # Primary key
-      {fingerprint = "AE72 51E3 A241 ECDA FB6B  F59D 4399 191B 9DD5 FABA";}
+      { fingerprint = "AE72 51E3 A241 ECDA FB6B  F59D 4399 191B 9DD5 FABA"; }
       # Subkey
-      {fingerprint = "F352 C405 5653 B943 0FE0  341A E4B4 7D6A 9A56 73CD";}
+      { fingerprint = "F352 C405 5653 B943 0FE0  341A E4B4 7D6A 9A56 73CD"; }
     ];
     matrix = "@alexstaeding:matrix.org";
     name = "Alexander Städing";
@@ -1417,8 +1417,8 @@ List of active NixOS maintainers.
     github = "Alper-Celik";
     githubId = 110625473;
     keys = [
-      {fingerprint = "6B69 19DD CEE0 FAF3 5C9F  2984 FA90 C0AB 738A B873";}
-      {fingerprint = "DF68 C500 4024 23CC F9C5  E6CA 3D17 C832 4696 FE70";}
+      { fingerprint = "6B69 19DD CEE0 FAF3 5C9F  2984 FA90 C0AB 738A B873"; }
+      { fingerprint = "DF68 C500 4024 23CC F9C5  E6CA 3D17 C832 4696 FE70"; }
     ];
   };
   alper-han = {
@@ -1457,7 +1457,7 @@ List of active NixOS maintainers.
     github = "AlyamanMas";
     githubId = 33905034;
     name = "Alyaman Huzaifa Massarani";
-    keys = [{fingerprint = "570D 147B 9514 08C6 2CD8  D530 515E 428A C916 D39C";}];
+    keys = [ { fingerprint = "570D 147B 9514 08C6 2CD8  D530 515E 428A C916 D39C"; } ];
   };
   amaanq = {
     email = "contact@amaanq.com";
@@ -1550,7 +1550,7 @@ List of active NixOS maintainers.
     email = "matilde@diffyq.xyz";
     github = "matilde-ametrine";
     githubId = 90799677;
-    keys = [{fingerprint = "7931 EB4E 4712 D7BE 04F8  6D34 07EE 1FFC A58A 11C5";}];
+    keys = [ { fingerprint = "7931 EB4E 4712 D7BE 04F8  6D34 07EE 1FFC A58A 11C5"; } ];
   };
   amfl = {
     email = "amfl@none.none";
@@ -1592,7 +1592,7 @@ List of active NixOS maintainers.
     github = "amyipdev";
     githubId = 46307646;
     name = "Amy Parker";
-    keys = [{fingerprint = "7786 034B D521 49F5 1B0A  2A14 B112 2F04 E962 DDC5";}];
+    keys = [ { fingerprint = "7786 034B D521 49F5 1B0A  2A14 B112 2F04 E962 DDC5"; } ];
   };
   amz-x = {
     email = "mail@amz-x.com";
@@ -1617,7 +1617,7 @@ List of active NixOS maintainers.
     github = "0x61nas";
     githubId = 44965145;
     name = "Anas Elgarhy";
-    keys = [{fingerprint = "E10B D192 9231 08C7 3C35 7EC3 83E0 3DC6 F383 4086";}];
+    keys = [ { fingerprint = "E10B D192 9231 08C7 3C35 7EC3 83E0 3DC6 F383 4086"; } ];
   };
   andehen = {
     email = "git@andehen.net";
@@ -1687,7 +1687,7 @@ List of active NixOS maintainers.
     email = "andreas@hgk.me";
     github = "andreashgk";
     githubId = 36563463;
-    keys = [{fingerprint = "E1C1 693D 0FF7 E8FD 73F2  C145 A894 A279 2F01 5C46";}];
+    keys = [ { fingerprint = "E1C1 693D 0FF7 E8FD 73F2  C145 A894 A279 2F01 5C46"; } ];
   };
   andreasvoss = {
     name = "andreasvoss";
@@ -1762,7 +1762,7 @@ List of active NixOS maintainers.
     githubId = 9789467;
     email = "nix@andrewzah.com";
     matrix = "@andrewzah:matrix.abare.party";
-    keys = [{fingerprint = "D87B D9DC F11B ACD6 CDB4 0CB2 1373 2FB1 3E61 E0BE";}];
+    keys = [ { fingerprint = "D87B D9DC F11B ACD6 CDB4 0CB2 1373 2FB1 3E61 E0BE"; } ];
   };
   Andy3153 = {
     name = "Andrei Dobrete";
@@ -1805,14 +1805,14 @@ List of active NixOS maintainers.
     matrix = "@angryant:envs.net";
     github = "AngryAnt";
     githubId = 102513;
-    keys = [{fingerprint = "B7B7 582E 564E 789B FCB8  71AB 0C6D FE2F B234 534A";}];
+    keys = [ { fingerprint = "B7B7 582E 564E 789B FCB8  71AB 0C6D FE2F B234 534A"; } ];
   };
   anhdle14 = {
     name = "Le Anh Duc";
     email = "anhdle14@icloud.com";
     github = "anhdle14";
     githubId = 9645992;
-    keys = [{fingerprint = "AA4B 8EC3 F971 D350 482E  4E20 0299 AFF9 ECBB 5169";}];
+    keys = [ { fingerprint = "AA4B 8EC3 F971 D350 482E  4E20 0299 AFF9 ECBB 5169"; } ];
   };
   anhduy = {
     email = "vo@anhduy.io";
@@ -1825,7 +1825,7 @@ List of active NixOS maintainers.
     email = "i@anillc.cn";
     github = "Anillc";
     githubId = 23411248;
-    keys = [{fingerprint = "6141 1E4F FE10 CE7B 2E14  CD76 0BE8 A88F 47B2 145C";}];
+    keys = [ { fingerprint = "6141 1E4F FE10 CE7B 2E14  CD76 0BE8 A88F 47B2 145C"; } ];
   };
   anirrudh = {
     email = "anik597@gmail.com";
@@ -1838,7 +1838,7 @@ List of active NixOS maintainers.
     github = "ap-1";
     githubId = 67872951;
     name = "Anish Pallati";
-    keys = [{fingerprint = "2A0A 16F5 E026 BE3B A47F B7A6 841A FB68 9A5B ACCB";}];
+    keys = [ { fingerprint = "2A0A 16F5 E026 BE3B A47F B7A6 841A FB68 9A5B ACCB"; } ];
   };
   ankhers = {
     email = "me@ankhers.dev";
@@ -1890,9 +1890,9 @@ List of active NixOS maintainers.
     matrix = "@anpin:matrix.org";
     name = "Pavel Anpin";
     keys = [
-      {fingerprint = "06E8 4FF6 0CCF 7AFD 5101  76C9 0FBC D3EE 6310 7407";}
+      { fingerprint = "06E8 4FF6 0CCF 7AFD 5101  76C9 0FBC D3EE 6310 7407"; }
       # compare with https://keybase.io/anpin/pgp_keys.asc
-      {fingerprint = "DADF F3EA 06DC 8C1B 100A  24DB 312E 8F17 91C5 DA8C";}
+      { fingerprint = "DADF F3EA 06DC 8C1B 100A  24DB 312E 8F17 91C5 DA8C"; }
     ];
   };
   anpryl = {
@@ -1907,7 +1907,7 @@ List of active NixOS maintainers.
     githubId = 48802534;
     name = "Anselm Schüler";
     matrix = "@schuelermine:matrix.org";
-    keys = [{fingerprint = "CDBF ECA8 36FE E340 1CEB  58FF BA34 EE1A BA3A 0955";}];
+    keys = [ { fingerprint = "CDBF ECA8 36FE E340 1CEB  58FF BA34 EE1A BA3A 0955"; } ];
   }; # currently on hiatus, please do not ping until this notice is removed (or if it’s been like two years)
   anstylian = {
     email = "agathangelos.stylianidis@gmail.com";
@@ -1921,7 +1921,7 @@ List of active NixOS maintainers.
     githubId = 220084;
     name = "Anthony Roussel";
     matrix = "@anthonyrsl:matrix.org";
-    keys = [{fingerprint = "472D 368A F107 F443 F3A5  C712 9DC4 987B 1A55 E75E";}];
+    keys = [ { fingerprint = "472D 368A F107 F443 F3A5  C712 9DC4 987B 1A55 E75E"; } ];
   };
   antipatico = {
     email = "code@bootkit.dev";
@@ -1957,7 +1957,7 @@ List of active NixOS maintainers.
     github = "antonmosich";
     githubId = 27223336;
     name = "Anton Mosich";
-    keys = [{fingerprint = "F401 287C 324F 0A1C B321  657B 9B96 97B8 FB18 7D14";}];
+    keys = [ { fingerprint = "F401 287C 324F 0A1C B321  657B 9B96 97B8 FB18 7D14"; } ];
   };
   antono = {
     email = "self@antono.info";
@@ -2019,7 +2019,7 @@ List of active NixOS maintainers.
     github = "aplund";
     githubId = 1369436;
     name = "Austin Lund";
-    keys = [{fingerprint = "7083 E268 4BFD 845F 2B84  9E74 B695 8918 ED23 32CE";}];
+    keys = [ { fingerprint = "7083 E268 4BFD 845F 2B84  9E74 B695 8918 ED23 32CE"; } ];
   };
   aporro = {
     email = "git@aporro.dev";
@@ -2039,8 +2039,8 @@ List of active NixOS maintainers.
     githubId = 2477952;
     name = "Kalle Fagerberg";
     keys = [
-      {fingerprint = "F68E 6DB3 79FB 1FF0 7C72  6479 9874 DEDD 3592 5ED0";}
-      {fingerprint = "8DDB 3994 0A34 4FE5 4F3B  3E77 F161 001D EE78 1051";}
+      { fingerprint = "F68E 6DB3 79FB 1FF0 7C72  6479 9874 DEDD 3592 5ED0"; }
+      { fingerprint = "8DDB 3994 0A34 4FE5 4F3B  3E77 F161 001D EE78 1051"; }
     ];
   };
   applePrincess = {
@@ -2048,7 +2048,7 @@ List of active NixOS maintainers.
     github = "applePrincess";
     githubId = 17154507;
     name = "Lein Matsumaru";
-    keys = [{fingerprint = "BF8B F725 DA30 E53E 7F11  4ED8 AAA5 0652 F047 9205";}];
+    keys = [ { fingerprint = "BF8B F725 DA30 E53E 7F11  4ED8 AAA5 0652 F047 9205"; } ];
   };
   appsforartists = {
     github = "appsforartists";
@@ -2283,7 +2283,7 @@ List of active NixOS maintainers.
     github = "artemist";
     githubId = 1226638;
     name = "Artemis Tosini";
-    keys = [{fingerprint = "3D2B B230 F9FA F0C5 1832  46DD 4FDC 96F1 61E7 BA8A";}];
+    keys = [ { fingerprint = "3D2B B230 F9FA F0C5 1832  46DD 4FDC 96F1 61E7 BA8A"; } ];
   };
   arthur = {
     email = "me@arthur.li";
@@ -2375,14 +2375,14 @@ List of active NixOS maintainers.
     email = "software@conlon.dev";
     github = "a1994sc";
     githubId = 1966320;
-    keys = [{fingerprint = "E1F3 9B80 47A5 1EB9 01F8 C385 7FE3 F668 49737 F37";}];
+    keys = [ { fingerprint = "E1F3 9B80 47A5 1EB9 01F8 C385 7FE3 F668 49737 F37"; } ];
   };
   asciimoth = {
     name = "Andrew";
     email = "ascii@moth.contact";
     github = "asciimoth";
     githubId = 91414737;
-    keys = [{fingerprint = "C5C8 4658 CCFD 7E8E 71DE  E933 AF3A E54F C3A3 5C9F";}];
+    keys = [ { fingerprint = "C5C8 4658 CCFD 7E8E 71DE  E933 AF3A E54F C3A3 5C9F"; } ];
   };
   ashalkhakov = {
     email = "artyom.shalkhakov@gmail.com";
@@ -2426,7 +2426,7 @@ List of active NixOS maintainers.
     github = "ashuramaruzxc";
     githubId = 72100551;
     name = "Mariia Holovata";
-    keys = [{fingerprint = "409D 201E 9450 8732 A49E  D0FC 6BDA F874 0068 08DF";}];
+    keys = [ { fingerprint = "409D 201E 9450 8732 A49E  D0FC 6BDA F874 0068 08DF"; } ];
   };
   asininemonkey = {
     email = "nixpkgs@asininemonkey.com";
@@ -2457,7 +2457,7 @@ List of active NixOS maintainers.
     github = "AsPulse";
     githubId = 84216737;
     name = "AsPulse / あすぱる";
-    keys = [{fingerprint = "C919 E69E A7C0 E147 9E0F  C26E 1EDA D0C6 70BD 062D";}];
+    keys = [ { fingerprint = "C919 E69E A7C0 E147 9E0F  C26E 1EDA D0C6 70BD 062D"; } ];
   };
   assistant = {
     email = "assistant.moetron@gmail.com";
@@ -2484,7 +2484,7 @@ List of active NixOS maintainers.
     email = "chmont@protonmail.com";
     github = "astratagem";
     githubId = 1757914;
-    keys = [{fingerprint = "6460 4147 C434 F65E C306  A21F 135E EDD0 F719 34F3";}];
+    keys = [ { fingerprint = "6460 4147 C434 F65E C306  A21F 135E EDD0 F719 34F3"; } ];
   };
   astro = {
     email = "astro@spaceboyz.net";
@@ -2497,7 +2497,7 @@ List of active NixOS maintainers.
     github = "astrobeastie";
     githubId = 26362368;
     name = "Vincent Fischer";
-    keys = [{fingerprint = "BF47 81E1 F304 1ADF 18CE  C401 DE16 C7D1 536D A72F";}];
+    keys = [ { fingerprint = "BF47 81E1 F304 1ADF 18CE  C401 DE16 C7D1 536D A72F"; } ];
   };
   asymmetric = {
     email = "lorenzo@mailbox.org";
@@ -2511,7 +2511,7 @@ List of active NixOS maintainers.
     github = "aszlig";
     githubId = 192147;
     name = "aszlig";
-    keys = [{fingerprint = "DD52 6BC7 767D BA28 16C0 95E5 6840 89CE 67EB B691";}];
+    keys = [ { fingerprint = "DD52 6BC7 767D BA28 16C0 95E5 6840 89CE 67EB B691"; } ];
   };
   atagen = {
     name = "atagen";
@@ -2536,7 +2536,7 @@ List of active NixOS maintainers.
     github = "AtaraxiaSjel";
     githubId = 5314145;
     name = "Dmitriy";
-    keys = [{fingerprint = "922D A6E7 58A0 FE4C FAB4 E4B2 FD26 6B81 0DF4 8DF2";}];
+    keys = [ { fingerprint = "922D A6E7 58A0 FE4C FAB4 E4B2 FD26 6B81 0DF4 8DF2"; } ];
   };
   atemu = {
     name = "Atemu";
@@ -2567,7 +2567,7 @@ List of active NixOS maintainers.
     email = "m.abdolirad@gmail.com";
     github = "atkrad";
     githubId = 351364;
-    keys = [{fingerprint = "0380 F2F8 DF7A BA1A E7DB  D84A 1935 1496 62CA FDB8";}];
+    keys = [ { fingerprint = "0380 F2F8 DF7A BA1A E7DB  D84A 1935 1496 62CA FDB8"; } ];
   };
   atnnn = {
     email = "etienne@atnnn.com";
@@ -2581,7 +2581,7 @@ List of active NixOS maintainers.
     github = "atomicptr";
     githubId = 674705;
     matrix = "@atomicptr:matrix.org";
-    keys = [{fingerprint = "C461 E985 FBF3 4215 A43B  25D0 7930 ECC1 7FA0 A9FC";}];
+    keys = [ { fingerprint = "C461 E985 FBF3 4215 A43B  25D0 7930 ECC1 7FA0 A9FC"; } ];
   };
   atry = {
     name = "Bo Yang";
@@ -2594,7 +2594,7 @@ List of active NixOS maintainers.
     email = "attila@dorn.haus";
     github = "attilaolah";
     githubId = 196617;
-    keys = [{fingerprint = "BF2E 4759 74D3 88E0 E30C  9604 07E6 C064 3FD1 42C3";}];
+    keys = [ { fingerprint = "BF2E 4759 74D3 88E0 E30C  9604 07E6 C064 3FD1 42C3"; } ];
   };
   auchter = {
     name = "Michael Auchter";
@@ -2662,7 +2662,7 @@ List of active NixOS maintainers.
     email = "sven@autumnal.de";
     github = "sevenautumns";
     githubId = 20627275;
-    keys = [{fingerprint = "6A2E 7FDD 1037 11A8 B996  E28E B051 064E 2FCA B71B";}];
+    keys = [ { fingerprint = "6A2E 7FDD 1037 11A8 B996  E28E B051 064E 2FCA B71B"; } ];
   };
   av-gal = {
     email = "alex.v.galvin@gmail.com";
@@ -2711,14 +2711,14 @@ List of active NixOS maintainers.
     email = "alex@averyan.ru";
     github = "averyanalex";
     githubId = 59499799;
-    keys = [{fingerprint = "A0FF 4F26 6B80 0B86 726D  EA5B 3C23 C7BD 9945 2036";}];
+    keys = [ { fingerprint = "A0FF 4F26 6B80 0B86 726D  EA5B 3C23 C7BD 9945 2036"; } ];
   };
   averyvigolo = {
     email = "nixpkgs@averyv.me";
     github = "averyvigolo";
     githubId = 26379999;
     name = "Avery Vigolo";
-    keys = [{fingerprint = "9848 B216 BCBE 29BB 1C6A  E0D5 7A4D F5A8 CDBD 49C7";}];
+    keys = [ { fingerprint = "9848 B216 BCBE 29BB 1C6A  E0D5 7A4D F5A8 CDBD 49C7"; } ];
   };
   avh4 = {
     email = "gruen0aermel@gmail.com";
@@ -2731,14 +2731,14 @@ List of active NixOS maintainers.
     github = "aviallon";
     githubId = 7479436;
     name = "Antoine Viallon";
-    keys = [{fingerprint = "4AC4 A28D 7208 FC6F 2B51  5EA9 D126 B13A B555 E16F";}];
+    keys = [ { fingerprint = "4AC4 A28D 7208 FC6F 2B51  5EA9 D126 B13A B555 E16F"; } ];
   };
   avitex = {
     email = "theavitex@gmail.com";
     github = "avitex";
     githubId = 5110816;
     name = "avitex";
-    keys = [{fingerprint = "271E 136C 178E 06FA EA4E  B854 8B36 6C44 3CAB E942";}];
+    keys = [ { fingerprint = "271E 136C 178E 06FA EA4E  B854 8B36 6C44 3CAB E942"; } ];
   };
   avnik = {
     email = "avn@avnik.info";
@@ -2804,7 +2804,7 @@ List of active NixOS maintainers.
     matrix = "@azahi:azahi.cc";
     github = "azahi";
     githubId = 22211000;
-    keys = [{fingerprint = "2688 0377 C31D 9E81 9BDF  83A8 C8C6 BDDB 3847 F72B";}];
+    keys = [ { fingerprint = "2688 0377 C31D 9E81 9BDF  83A8 C8C6 BDDB 3847 F72B"; } ];
   };
   azazak123 = {
     email = "azazaka2002@gmail.com";
@@ -2847,14 +2847,14 @@ List of active NixOS maintainers.
     github = "B4dM4n";
     githubId = 448169;
     name = "Fabian Möller";
-    keys = [{fingerprint = "6309 E212 29D4 DA30 AF24  BDED 754B 5C09 63C4 2C50";}];
+    keys = [ { fingerprint = "6309 E212 29D4 DA30 AF24  BDED 754B 5C09 63C4 2C50"; } ];
   };
   babbaj = {
     name = "babbaj";
     email = "babbaj45@gmail.com";
     github = "babbaj";
     githubId = 12820770;
-    keys = [{fingerprint = "6FBC A462 4EAF C69C A7C4  98C1 F044 3098 48A0 7CAC";}];
+    keys = [ { fingerprint = "6FBC A462 4EAF C69C A7C4  98C1 F044 3098 48A0 7CAC"; } ];
   };
   babeuh = {
     name = "Raphael Le Goaller";
@@ -2887,7 +2887,7 @@ List of active NixOS maintainers.
     matrix = "@badele:matrix.org";
     github = "badele";
     githubId = 2806307;
-    keys = [{fingerprint = "00F4 21C4 C537 7BA3 9820 E13F 6B95 E13D E469 CC5D";}];
+    keys = [ { fingerprint = "00F4 21C4 C537 7BA3 9820 E13F 6B95 E13D E469 CC5D"; } ];
   };
   badmutex = {
     email = "github@badi.sh";
@@ -3014,7 +3014,7 @@ List of active NixOS maintainers.
     github = "wandersoncferreira";
     githubId = 17708295;
     name = "Wanderson Ferreira";
-    keys = [{fingerprint = "A3E1 C409 B705 50B3 BF41  492B 5684 0A61 4DBE 37AE";}];
+    keys = [ { fingerprint = "A3E1 C409 B705 50B3 BF41  492B 5684 0A61 4DBE 37AE"; } ];
   };
   bashsu = {
     name = "Joeal Subash";
@@ -3028,14 +3028,14 @@ List of active NixOS maintainers.
     matrix = "@bastaynav:matrix.org";
     github = "bastaynav";
     githubId = 6987136;
-    keys = [{fingerprint = "2C6D 37D4 6AA1 DCDA BE8D  F346 43E2 CF4C 01B9 4940";}];
+    keys = [ { fingerprint = "2C6D 37D4 6AA1 DCDA BE8D  F346 43E2 CF4C 01B9 4940"; } ];
   };
   BastianAsmussen = {
     name = "Bastian Asmussen";
     email = "bastian@asmussen.tech";
     github = "BastianAsmussen";
     githubId = 76102128;
-    keys = [{fingerprint = "3B11 7469 0893 85E7 16C2  7CD9 0FE5 A355 DBC9 2568";}];
+    keys = [ { fingerprint = "3B11 7469 0893 85E7 16C2  7CD9 0FE5 A355 DBC9 2568"; } ];
   };
   basvandijk = {
     email = "v.dijk.bas@gmail.com";
@@ -3067,7 +3067,7 @@ List of active NixOS maintainers.
     matrix = "@baukexyz:matrix.org";
     github = "Bauke";
     githubId = 19501722;
-    keys = [{fingerprint = "C593 27B5 9D0F 2622 23F6  1D03 C1C0 F299 52BC F558";}];
+    keys = [ { fingerprint = "C593 27B5 9D0F 2622 23F6  1D03 C1C0 F299 52BC F558"; } ];
   };
   bb2020 = {
     github = "bb2020";
@@ -3196,7 +3196,7 @@ List of active NixOS maintainers.
     github = "fmbearmf";
     githubId = 77757734;
     email = "close.line3633@fastmail.com";
-    keys = [{fingerprint = "FAD9F10819FA179515CD1B9FAFD359B057CEEE04";}];
+    keys = [ { fingerprint = "FAD9F10819FA179515CD1B9FAFD359B057CEEE04"; } ];
   };
   beeb = {
     name = "Valentin Bersier";
@@ -3209,7 +3209,7 @@ List of active NixOS maintainers.
     email = "blcknc@pm.me";
     github = "bellackn";
     githubId = 32039602;
-    keys = [{fingerprint = "2B46 58FF 887A 8366 F88B  BE92 CF83 0BB3 B973 9A6A";}];
+    keys = [ { fingerprint = "2B46 58FF 887A 8366 F88B  BE92 CF83 0BB3 B973 9A6A"; } ];
   };
   bemeritus = {
     name = "Shohrux Rasulov";
@@ -3222,14 +3222,14 @@ List of active NixOS maintainers.
     email = "ben9986.unvmn@passinbox.com";
     github = "Ben9986";
     githubId = 38633150;
-    keys = [{fingerprint = "03C7 A587 74B3 F0E8 CE1F  4F8E ABBC DD77 69BC D3B0";}];
+    keys = [ { fingerprint = "03C7 A587 74B3 F0E8 CE1F  4F8E ABBC DD77 69BC D3B0"; } ];
   };
   benaryorg = {
     name = "benaryorg";
     email = "binary@benary.org";
     github = "benaryorg";
     githubId = 6145260;
-    keys = [{fingerprint = "804B 6CB8 AED5 61D9 3DAD  4DC5 E2F2 2C5E DF20 119D";}];
+    keys = [ { fingerprint = "804B 6CB8 AED5 61D9 3DAD  4DC5 E2F2 2C5E DF20 119D"; } ];
   };
   benchand = {
     name = "Ben Chand";
@@ -3249,14 +3249,14 @@ List of active NixOS maintainers.
     email = "b.broich@posteo.de";
     github = "BenediktBroich";
     githubId = 32903896;
-    keys = [{fingerprint = "CB5C 7B3C 3E6F 2A59 A583  A90A 8A60 0376 7BE9 5976";}];
+    keys = [ { fingerprint = "CB5C 7B3C 3E6F 2A59 A583  A90A 8A60 0376 7BE9 5976"; } ];
   };
   benesim = {
     name = "Benjamin Isbarn";
     email = "benjamin.isbarn@gmail.com";
     github = "BeneSim";
     githubId = 29384538;
-    keys = [{fingerprint = "D35E C9CE E631 638F F1D8  B401 6F0E 410D C3EE D02";}];
+    keys = [ { fingerprint = "D35E C9CE E631 638F F1D8  B401 6F0E 410D C3EE D02"; } ];
   };
   bengsparks = {
     email = "benjamin.sparks@protonmail.com";
@@ -3281,7 +3281,7 @@ List of active NixOS maintainers.
     email = "benjaminedwardwebb@gmail.com";
     github = "benjaminedwardwebb";
     githubId = 7118777;
-    keys = [{fingerprint = "E9A3 7864 2165 28CE 507C  CA82 72EA BF75 C331 CD25";}];
+    keys = [ { fingerprint = "E9A3 7864 2165 28CE 507C  CA82 72EA BF75 C331 CD25"; } ];
   };
   benkuhn = {
     email = "ben@ben-kuhn.com";
@@ -3294,7 +3294,7 @@ List of active NixOS maintainers.
     github = "benlemasurier";
     githubId = 47993;
     name = "Ben LeMasurier";
-    keys = [{fingerprint = "0FD4 7407 EFD4 8FD8 8BF5  87B3 248D 430A E8E7 4189";}];
+    keys = [ { fingerprint = "0FD4 7407 EFD4 8FD8 8BF5  87B3 248D 430A E8E7 4189"; } ];
   };
   benley = {
     email = "benley@gmail.com";
@@ -3344,7 +3344,7 @@ List of active NixOS maintainers.
     email = "nicolas@normie.dev";
     github = "berbiche";
     githubId = 20448408;
-    keys = [{fingerprint = "D446 E58D 87A0 31C7 EC15  88D7 B461 2924 45C6 E696";}];
+    keys = [ { fingerprint = "D446 E58D 87A0 31C7 EC15  88D7 B461 2924 45C6 E696"; } ];
   };
   berce = {
     email = "bert.moens@gmail.com";
@@ -3369,7 +3369,7 @@ List of active NixOS maintainers.
     email = "eric.berquist@gmail.com";
     github = "berquist";
     githubId = 727571;
-    keys = [{fingerprint = "AAD4 3B70 A504 9675 CFC8  B101 BAFD 205D 5FA2 B329";}];
+    keys = [ { fingerprint = "AAD4 3B70 A504 9675 CFC8  B101 BAFD 205D 5FA2 B329"; } ];
   };
   berrij = {
     email = "jonathan@berrisch.biz";
@@ -3377,7 +3377,7 @@ List of active NixOS maintainers.
     name = "Jonathan Berrisch";
     github = "BerriJ";
     githubId = 37799358;
-    keys = [{fingerprint = "42 B6 CC90 6 A91 EA4F 8 A7E 315 B 30 DC 5398 152 C 5310";}];
+    keys = [ { fingerprint = "42 B6 CC90 6 A91 EA4F 8 A7E 315 B 30 DC 5398 152 C 5310"; } ];
   };
   berryp = {
     email = "berryphillips@gmail.com";
@@ -3390,7 +3390,7 @@ List of active NixOS maintainers.
     email = "berto.f@protonmail.com";
     github = "bertof";
     githubId = 9915675;
-    keys = [{fingerprint = "17C5 1EF9 C0FE 2EB2 FE56  BB53 FE98 AE5E C52B 1056";}];
+    keys = [ { fingerprint = "17C5 1EF9 C0FE 2EB2 FE56  BB53 FE98 AE5E C52B 1056"; } ];
   };
   betaboon = {
     email = "betaboon@0x80.ninja";
@@ -3403,7 +3403,7 @@ List of active NixOS maintainers.
     email = "nixpkgs@beviu.com";
     github = "beviu";
     githubId = 56923875;
-    keys = [{fingerprint = "30D6 A755 E3C3 5797 CBBB  05B6 CD20 2E66 5CAD 7D06";}];
+    keys = [ { fingerprint = "30D6 A755 E3C3 5797 CBBB  05B6 CD20 2E66 5CAD 7D06"; } ];
   };
   bew = {
     email = "benoit.dechezelles@gmail.com";
@@ -3481,7 +3481,7 @@ List of active NixOS maintainers.
     github = "Binary-Eater";
     githubId = 10691440;
     name = "Rahul Rameshbabu";
-    keys = [{fingerprint = "678A 8DF1 D9F2 B51B 7110  BE53 FF24 7B3E 5411 387B";}];
+    keys = [ { fingerprint = "678A 8DF1 D9F2 B51B 7110  BE53 FF24 7B3E 5411 387B"; } ];
   };
   binarycat = {
     email = "binarycat@envs.net";
@@ -3564,7 +3564,7 @@ List of active NixOS maintainers.
     email = "blankparticle@gmail.com";
     github = "BlankParticle";
     githubId = 130567419;
-    keys = [{fingerprint = "1757 64C3 7065 AA8D 614D  41C9 0ACE 126D 7B35 9261";}];
+    keys = [ { fingerprint = "1757 64C3 7065 AA8D 614D  41C9 0ACE 126D 7B35 9261"; } ];
   };
   blanky0230 = {
     email = "blanky0230@gmail.com";
@@ -3578,7 +3578,7 @@ List of active NixOS maintainers.
     name = "Brian Lee";
     github = "bleetube";
     githubId = 77934086;
-    keys = [{fingerprint = "4CA3 48F6 8FE1 1777 8EDA 3860 B9A2 C1B0 25EC 2C55";}];
+    keys = [ { fingerprint = "4CA3 48F6 8FE1 1777 8EDA 3860 B9A2 C1B0 25EC 2C55"; } ];
   };
   blemouzy = {
     email = "blemouzy.ml@gmail.com";
@@ -3760,7 +3760,7 @@ List of active NixOS maintainers.
     matrix = "@bonus:bonusplay.pl";
     github = "BonusPlay";
     githubId = 8405359;
-    keys = [{fingerprint = "8279 6487 A4CA 2A28 E8B3  3CD6 C7F9 9743 6A20 4683";}];
+    keys = [ { fingerprint = "8279 6487 A4CA 2A28 E8B3  3CD6 C7F9 9743 6A20 4683"; } ];
   };
   booklearner = {
     name = "booklearner";
@@ -3768,7 +3768,7 @@ List of active NixOS maintainers.
     matrix = "@booklearner:matrix.org";
     github = "booklearner";
     githubId = 103979114;
-    keys = [{fingerprint = "17C7 95D4 871C 2F87 83C8  053D 0C61 C4E5 907F 76C8";}];
+    keys = [ { fingerprint = "17C7 95D4 871C 2F87 83C8  053D 0C61 C4E5 907F 76C8"; } ];
   };
   booniepepper = {
     name = "J.R. Hill";
@@ -3837,7 +3837,7 @@ List of active NixOS maintainers.
     matrix = "@soispha:vhack.eu";
     github = "bpeetz";
     githubId = 140968250;
-    keys = [{fingerprint = "8321 ED3A 8DB9 99A5 1F3B  F80F F268 2914 EA42 DE26";}];
+    keys = [ { fingerprint = "8321 ED3A 8DB9 99A5 1F3B  F80F F268 2914 EA42 DE26"; } ];
   };
   br337 = {
     email = "brian.porumb@proton.me";
@@ -3856,7 +3856,7 @@ List of active NixOS maintainers.
     github = "bradleyjones";
     githubId = 2159185;
     name = "Bradley Jones";
-    keys = [{fingerprint = "FE6E 9D7A 6ECC C6E7 8F7B  F166 3A0E 7022 EBAD D1AA";}];
+    keys = [ { fingerprint = "FE6E 9D7A 6ECC C6E7 8F7B  F166 3A0E 7022 EBAD D1AA"; } ];
   };
   brahyerr = {
     name = "Bryant Pham";
@@ -3918,7 +3918,7 @@ List of active NixOS maintainers.
     github = "bretek";
     githubId = 79257746;
     name = "Joseph Madden";
-    keys = [{fingerprint = "3CF8 E983 2219 AB4B 0E19  158E 6112 1921 C9F8 117C";}];
+    keys = [ { fingerprint = "3CF8 E983 2219 AB4B 0E19  158E 6112 1921 C9F8 117C"; } ];
   };
   brettlyons = {
     email = "blyons@fastmail.com";
@@ -3943,7 +3943,7 @@ List of active NixOS maintainers.
     email = "brian@linuxpenguins.xyz";
     github = "brianmay";
     githubId = 112729;
-    keys = [{fingerprint = "D636 5126 A92D B560 C627  ACED 1784 577F 811F 6EAC";}];
+    keys = [ { fingerprint = "D636 5126 A92D B560 C627  ACED 1784 577F 811F 6EAC"; } ];
   };
   brianmcgee = {
     name = "Brian McGee";
@@ -3962,14 +3962,14 @@ List of active NixOS maintainers.
     email = "hello@bricked.dev";
     github = "brckd";
     githubId = 92804487;
-    keys = [{fingerprint = "58A2 81E6 2FBD 6E4E 664C  B603 7B4D 2A02 BB0E C28C";}];
+    keys = [ { fingerprint = "58A2 81E6 2FBD 6E4E 664C  B603 7B4D 2A02 BB0E C28C"; } ];
   };
   bricklou = {
     name = "Bricklou";
     email = "louis13.bailleau@gmail.com";
     github = "bricklou";
     githubId = 15181236;
-    keys = [{fingerprint = "AE1E 3B80 7727 C974 B972  AB3C C324 01C3 BF52 1179";}];
+    keys = [ { fingerprint = "AE1E 3B80 7727 C974 B972  AB3C C324 01C3 BF52 1179"; } ];
   };
   britter = {
     name = "Benedikt Ritter";
@@ -3988,7 +3988,7 @@ List of active NixOS maintainers.
     github = "brhoades";
     githubId = 4763746;
     name = "Billy Rhoades";
-    keys = [{fingerprint = "BF4FCB85C69989B4ED95BF938AE74787A4B7C07E";}];
+    keys = [ { fingerprint = "BF4FCB85C69989B4ED95BF938AE74787A4B7C07E"; } ];
   };
   broke = {
     email = "broke@in-fucking.space";
@@ -4018,7 +4018,7 @@ List of active NixOS maintainers.
     email = "bsc@brsvh.org";
     github = "brsvh";
     githubId = 63050399;
-    keys = [{fingerprint = "7B74 0DB9 F2AC 6D3B 226B  C530 78D7 4502 D92E 0218";}];
+    keys = [ { fingerprint = "7B74 0DB9 F2AC 6D3B 226B  C530 78D7 4502 D92E 0218"; } ];
     matrix = "@brsvh:mozilla.org";
     name = "Burgess Chang";
   };
@@ -4081,7 +4081,7 @@ List of active NixOS maintainers.
     github = "Builditluc";
     githubId = 37375448;
     name = "Builditluc";
-    keys = [{fingerprint = "FF16E475723B8C1E57A6B2569374074AE2D6F20E";}];
+    keys = [ { fingerprint = "FF16E475723B8C1E57A6B2569374074AE2D6F20E"; } ];
   };
   burdzwastaken = {
     email = "burdz@burdz.net";
@@ -4179,8 +4179,8 @@ List of active NixOS maintainers.
     github = "c4patino";
     githubId = 79673111;
     keys = [
-      {fingerprint = "EA60 D516 A926 7532 369D  3E67 E161 DF22 9EC1 280E";}
-      {fingerprint = "D088 A5AF C45B 78D1 CD4F  457C 6957 B3B6 46F2 BB4E";}
+      { fingerprint = "EA60 D516 A926 7532 369D  3E67 E161 DF22 9EC1 280E"; }
+      { fingerprint = "D088 A5AF C45B 78D1 CD4F  457C 6957 B3B6 46F2 BB4E"; }
     ];
   };
   caarlos0 = {
@@ -4196,8 +4196,8 @@ List of active NixOS maintainers.
     name = "Vladimir Serov";
     keys = [
       # compare with https://keybase.io/cab404
-      {fingerprint = "1BB96810926F4E715DEF567E6BA7C26C3FDF7BB3";}
-      {fingerprint = "1EBC648C64D6045463013B3EB7EFFC271D55DB8A";}
+      { fingerprint = "1BB96810926F4E715DEF567E6BA7C26C3FDF7BB3"; }
+      { fingerprint = "1EBC648C64D6045463013B3EB7EFFC271D55DB8A"; }
     ];
   };
   cablehead = {
@@ -4225,8 +4225,8 @@ List of active NixOS maintainers.
     github = "cafkafk";
     githubId = 89321978;
     keys = [
-      {fingerprint = "7B9E E848 D074 AE03 7A0C  651A 8ED4 DEF7 375A 30C8";}
-      {fingerprint = "208A 2A66 8A2F CDE7 B5D3  8F64 CDDC 792F 6552 51ED";}
+      { fingerprint = "7B9E E848 D074 AE03 7A0C  651A 8ED4 DEF7 375A 30C8"; }
+      { fingerprint = "208A 2A66 8A2F CDE7 B5D3  8F64 CDDC 792F 6552 51ED"; }
     ];
   };
   cageyv = {
@@ -4235,7 +4235,7 @@ List of active NixOS maintainers.
     githubId = 51059484;
     name = "Vladmir Samoylov";
     keys = [
-      {fingerprint = "8916 F727 734E 77AB 437F  A33A 19AB 76F5 CEE1 1392";}
+      { fingerprint = "8916 F727 734E 77AB 437F  A33A 19AB 76F5 CEE1 1392"; }
     ];
   };
   CaiqueFigueiredo = {
@@ -4275,8 +4275,8 @@ List of active NixOS maintainers.
     githubId = 16057677;
     name = "Callum Leslie";
     keys = [
-      {fingerprint = "BC82 4BB5 1656 D144 285E  A0EC D382 C4AF EECE AA90";}
-      {fingerprint = "890B 06FB 209A 3E44 9491  C028 03B0 1F42 7831 BCFD";}
+      { fingerprint = "BC82 4BB5 1656 D144 285E  A0EC D382 C4AF EECE AA90"; }
+      { fingerprint = "890B 06FB 209A 3E44 9491  C028 03B0 1F42 7831 BCFD"; }
     ];
   };
   calvertvl = {
@@ -4336,7 +4336,7 @@ List of active NixOS maintainers.
     github = "cameronraysmith";
     githubId = 420942;
     name = "Cameron Smith";
-    keys = [{fingerprint = "3F14 C258 856E 88AE E0F9  661E FF04 3B36 8811 DD1C";}];
+    keys = [ { fingerprint = "3F14 C258 856E 88AE E0F9  661E FF04 3B36 8811 DD1C"; } ];
   };
   cameronyule = {
     email = "cameron@cameronyule.com";
@@ -4368,8 +4368,8 @@ List of active NixOS maintainers.
     githubId = 29519599;
     name = "Can H. Tartanoglu";
     keys = [
-      {fingerprint = "DF95 1EC0 9B8F 8094 C616  5589 1D63 6EDE 97DC 0280";}
-      {fingerprint = "818D 507F 1E62 139F 8A17  EAA6 4623 DEA0 6FDA CFE1";}
+      { fingerprint = "DF95 1EC0 9B8F 8094 C616  5589 1D63 6EDE 97DC 0280"; }
+      { fingerprint = "818D 507F 1E62 139F 8A17  EAA6 4623 DEA0 6FDA CFE1"; }
     ];
   };
   canndrew = {
@@ -4401,7 +4401,7 @@ List of active NixOS maintainers.
     email = "kiran@ostrolenk.co.uk";
     github = "CardboardTurkey";
     githubId = 34030186;
-    keys = [{fingerprint = "8BC7 74E4 A2EC 7507 3B61  A647 0BBB 1C8B 1C36 39EE";}];
+    keys = [ { fingerprint = "8BC7 74E4 A2EC 7507 3B61  A647 0BBB 1C8B 1C36 39EE"; } ];
   };
   carloscraveiro = {
     email = "carlos.craveiro@usp.br";
@@ -4635,7 +4635,7 @@ List of active NixOS maintainers.
     github = "LostAttractor";
     githubId = 46527539;
     name = "ChaosAttractor";
-    keys = [{fingerprint = "A137 4415 DB7C 6439 10EA  5BF1 0FEE 4E47 5940 E125";}];
+    keys = [ { fingerprint = "A137 4415 DB7C 6439 10EA  5BF1 0FEE 4E47 5940 E125"; } ];
   };
   charain = {
     email = "charain_li@outlook.com";
@@ -4677,7 +4677,7 @@ List of active NixOS maintainers.
     email = "chayleaf-nix@pavluk.org";
     github = "chayleaf";
     githubId = 9590981;
-    keys = [{fingerprint = "4314 3701 154D 9E5F 7051  7ECF 7817 1AD4 6227 E68E";}];
+    keys = [ { fingerprint = "4314 3701 154D 9E5F 7051  7ECF 7817 1AD4 6227 E68E"; } ];
     matrix = "@chayleaf:matrix.pavluk.org";
     name = "Anna Pavlyuk";
   };
@@ -4717,7 +4717,7 @@ List of active NixOS maintainers.
     githubId = 20300586;
     matrix = "@sammy:cherrykitten.dev";
     name = "CherryKitten";
-    keys = [{fingerprint = "264C FA1A 194C 585D F822  F673 C01A 7CBB A617 BD5F";}];
+    keys = [ { fingerprint = "264C FA1A 194C 585D F822  F673 C01A 7CBB A617 BD5F"; } ];
   };
   cherrypiejam = {
     github = "cherrypiejam";
@@ -4740,14 +4740,14 @@ List of active NixOS maintainers.
     name = "Diego Rodriguez";
     github = "Chili-Man";
     githubId = 631802;
-    keys = [{fingerprint = "099E 3F97 FA08 3D47 8C75  EBEC E0EB AD78 F019 0BD9";}];
+    keys = [ { fingerprint = "099E 3F97 FA08 3D47 8C75  EBEC E0EB AD78 F019 0BD9"; } ];
   };
   chillcicada = {
     email = "2210227279@qq.com";
     name = "chillcicada";
     github = "chillcicada";
     githubId = 116548943;
-    keys = [{fingerprint = "734C 20B3 33C4 FAB3 0BD0  743A 34C2 1231 0A99 754B";}];
+    keys = [ { fingerprint = "734C 20B3 33C4 FAB3 0BD0  743A 34C2 1231 0A99 754B"; } ];
   };
   chiroptical = {
     email = "chiroptical@gmail.com";
@@ -4817,7 +4817,7 @@ List of active NixOS maintainers.
     name = "chordtoll";
     github = "chordtoll";
     githubId = 542193;
-    keys = [{fingerprint = "A58D E7C6 C8DA F1F8 922E  4D2A 6F33 950B 4475 5770";}];
+    keys = [ { fingerprint = "A58D E7C6 C8DA F1F8 922E  4D2A 6F33 950B 4475 5770"; } ];
   };
   chpatrick = {
     email = "chpatrick@gmail.com";
@@ -4883,7 +4883,7 @@ List of active NixOS maintainers.
     github = "christoph-heiss";
     githubId = 7571069;
     name = "Christoph Heiss";
-    keys = [{fingerprint = "9C56 1D64 30B2 8D6B DCBC 9CEB 73D5 E7FD EE3D E49A";}];
+    keys = [ { fingerprint = "9C56 1D64 30B2 8D6B DCBC 9CEB 73D5 E7FD EE3D E49A"; } ];
   };
   christophcharles = {
     github = "christophcharles";
@@ -4901,7 +4901,7 @@ List of active NixOS maintainers.
     github = "chrjabs";
     githubId = 98587286;
     name = "Christoph Jabs";
-    keys = [{fingerprint = "47D6 1FEB CD86 F3EC D2E3  D68A 83D0 74F3 48B2 FD9D";}];
+    keys = [ { fingerprint = "47D6 1FEB CD86 F3EC D2E3  D68A 83D0 74F3 48B2 FD9D"; } ];
   };
   chuahou = {
     email = "human+github@chuahou.dev";
@@ -4914,7 +4914,7 @@ List of active NixOS maintainers.
     email = "nixos@chuang.cz";
     github = "chuangzhu";
     githubId = 31200881;
-    keys = [{fingerprint = "5D03 A5E6 0754 A3E3 CA57 5037 E838 CED8 1CFF D3F9";}];
+    keys = [ { fingerprint = "5D03 A5E6 0754 A3E3 CA57 5037 E838 CED8 1CFF D3F9"; } ];
   };
   chvp = {
     email = "nixpkgs@cvpetegem.be";
@@ -4969,7 +4969,7 @@ List of active NixOS maintainers.
     github = "RealityAnomaly";
     githubId = 5567402;
     name = "Alex Zero";
-    keys = [{fingerprint = "A0AA 4646 B8F6 9D45 4553  5A88 A515 50ED B450 302C";}];
+    keys = [ { fingerprint = "A0AA 4646 B8F6 9D45 4553  5A88 A515 50ED B450 302C"; } ];
   };
   cizniarova = {
     email = "gabriel.hosquet@epitech.eu";
@@ -5058,7 +5058,7 @@ List of active NixOS maintainers.
     github = "clebs";
     githubId = 1059661;
     name = "Borja Clemente";
-    keys = [{fingerprint = "C4E1 58BD FD33 3C77 B6C7  178E 2539 757E F64C 60DD";}];
+    keys = [ { fingerprint = "C4E1 58BD FD33 3C77 B6C7  178E 2539 757E F64C 60DD"; } ];
   };
   cleeyv = {
     email = "cleeyv@riseup.net";
@@ -5127,7 +5127,7 @@ List of active NixOS maintainers.
     github = "cmars";
     githubId = 23741;
     name = "Casey Marshall";
-    keys = [{fingerprint = "6B78 7E5F B493 FA4F D009  5D10 6DEC 2758 ACD5 A973";}];
+    keys = [ { fingerprint = "6B78 7E5F B493 FA4F D009  5D10 6DEC 2758 ACD5 A973"; } ];
   };
   cmcdragonkai = {
     email = "roger.qiu@matrix.ai";
@@ -5176,7 +5176,7 @@ List of active NixOS maintainers.
     github = "Coca162";
     githubId = 62479942;
     name = "Coca";
-    keys = [{fingerprint = "99CB 86FF 62BB 7DA4 8903  B16D 0328 2DF8 8179 AB19";}];
+    keys = [ { fingerprint = "99CB 86FF 62BB 7DA4 8903  B16D 0328 2DF8 8179 AB19"; } ];
   };
   cococolanosugar = {
     name = "George Xu";
@@ -5195,7 +5195,7 @@ List of active NixOS maintainers.
     github = "code-asher";
     githubId = 45609798;
     name = "Asher";
-    keys = [{fingerprint = "6E3A FA6D 915C C2A4 D26F  C53E 7BB4 BA9C 783D 2BBC";}];
+    keys = [ { fingerprint = "6E3A FA6D 915C C2A4 D26F  C53E 7BB4 BA9C 783D 2BBC"; } ];
   };
   codebam = {
     name = "Sean Behan";
@@ -5203,7 +5203,7 @@ List of active NixOS maintainers.
     matrix = "@codebam:fedora.im";
     github = "codebam";
     githubId = 6035884;
-    keys = [{fingerprint = "42CD E212 593C F2FD C723 48A8 0F6D 5021 A87F 92BA";}];
+    keys = [ { fingerprint = "42CD E212 593C F2FD C723 48A8 0F6D 5021 A87F 92BA"; } ];
   };
   codec = {
     email = "codec@fnord.cx";
@@ -5246,7 +5246,7 @@ List of active NixOS maintainers.
     name = "Guy Boldon";
     github = "codifryed";
     githubId = 27779510;
-    keys = [{fingerprint = "FDF5 EF67 8CC1 FE22 1845  6A22 CF7B BB5B C756 1BD3";}];
+    keys = [ { fingerprint = "FDF5 EF67 8CC1 FE22 1845  6A22 CF7B BB5B C756 1BD3"; } ];
   };
   coffeeispower = {
     email = "tiagodinis33@proton.me";
@@ -5260,7 +5260,7 @@ List of active NixOS maintainers.
     matrix = "@cofob:matrix.org";
     github = "cofob";
     githubId = 49928332;
-    keys = [{fingerprint = "5F3D 9D3D ECE0 8651 DE14  D29F ACAD 4265 E193 794D";}];
+    keys = [ { fingerprint = "5F3D 9D3D ECE0 8651 DE14  D29F ACAD 4265 E193 794D"; } ];
   };
   Cogitri = {
     email = "oss@cogitri.dev";
@@ -5294,7 +5294,7 @@ List of active NixOS maintainers.
     matrix = "@cole-h:matrix.org";
     github = "cole-h";
     githubId = 28582702;
-    keys = [{fingerprint = "68B8 0D57 B2E5 4AC3 EC1F  49B0 B37E 0F23 7101 6A4C";}];
+    keys = [ { fingerprint = "68B8 0D57 B2E5 4AC3 EC1F  49B0 B37E 0F23 7101 6A4C"; } ];
   };
   colemickens = {
     email = "cole.mickens@gmail.com";
@@ -5431,8 +5431,8 @@ List of active NixOS maintainers.
     matrix = "@corbansolo:matrix.org";
     name = "Corban Raun";
     keys = [
-      {fingerprint = "6607 0B24 8CE5 64ED 22CE  0950 A697 A56F 1F15 1189";}
-      {fingerprint = "D8CB 816A B678 A4E6 1EC7  5325 230F 4AC1 53F9 0F29";}
+      { fingerprint = "6607 0B24 8CE5 64ED 22CE  0950 A697 A56F 1F15 1189"; }
+      { fingerprint = "D8CB 816A B678 A4E6 1EC7  5325 230F 4AC1 53F9 0F29"; }
     ];
   };
   corbinwunderlich = {
@@ -5481,7 +5481,7 @@ List of active NixOS maintainers.
     github = "cpu";
     githubId = 292650;
     name = "Daniel McCarney";
-    keys = [{fingerprint = "8026 D24A A966 BF9C D3CD  CB3C 08FB 2BFC 470E 75B4";}];
+    keys = [ { fingerprint = "8026 D24A A966 BF9C D3CD  CB3C 08FB 2BFC 470E 75B4"; } ];
   };
   cr0n = {
     name = "cr0n";
@@ -5536,7 +5536,7 @@ List of active NixOS maintainers.
     name = "Robert Medeiros";
     github = "crimeminister";
     githubId = 29072;
-    keys = [{fingerprint = "E3BD A35E 590A 8D29 701A  9723 F448 7FA0 4BC6 44F2";}];
+    keys = [ { fingerprint = "E3BD A35E 590A 8D29 701A  9723 F448 7FA0 4BC6 44F2"; } ];
   };
   crinklywrappr = {
     email = "crinklywrappr@pm.me";
@@ -5561,7 +5561,7 @@ List of active NixOS maintainers.
     name = "Jan Möller";
     github = "croissong";
     githubId = 4162215;
-    keys = [{fingerprint = "CE97 9DEE 904C 26AA 3716  78C2 96A4 38F9 EE72 572F";}];
+    keys = [ { fingerprint = "CE97 9DEE 904C 26AA 3716  78C2 96A4 38F9 EE72 572F"; } ];
   };
   crschnick = {
     email = "crschnick@xpipe.io";
@@ -5575,14 +5575,14 @@ List of active NixOS maintainers.
     github = "CRTified";
     githubId = 2440581;
     name = "Carl Richard Theodor Schneider";
-    keys = [{fingerprint = "2017 E152 BB81 5C16 955C  E612 45BC C1E2 709B 1788";}];
+    keys = [ { fingerprint = "2017 E152 BB81 5C16 955C  E612 45BC C1E2 709B 1788"; } ];
   };
   Cryolitia = {
     name = "Cryolitia PukNgae";
     email = "Cryolitia@gmail.com";
     github = "Cryolitia";
     githubId = 23723294;
-    keys = [{fingerprint = "1C3C 6547 538D 7152 310C 0EEA 84DD 0C01 30A5 4DF7";}];
+    keys = [ { fingerprint = "1C3C 6547 538D 7152 310C 0EEA 84DD 0C01 30A5 4DF7"; } ];
   };
   cryptix = {
     email = "cryptix@riseup.net";
@@ -5649,7 +5649,7 @@ List of active NixOS maintainers.
     github = "cust0dian";
     githubId = 119854490;
     name = "Serg Nesterov";
-    keys = [{fingerprint = "6E7D BA30 DB5D BA60 693C  3BE3 1512 F6EB 84AE CC8C";}];
+    keys = [ { fingerprint = "6E7D BA30 DB5D BA60 693C  3BE3 1512 F6EB 84AE CC8C"; } ];
   };
   cwoac = {
     email = "oliver@codersoffortune.net";
@@ -5675,20 +5675,20 @@ List of active NixOS maintainers.
     github = "CyberShadow";
     githubId = 160894;
 
-    keys = [{fingerprint = "BBED 1B08 8CED 7F95 8917 FBE8 5004 F0FA D051 576D";}];
+    keys = [ { fingerprint = "BBED 1B08 8CED 7F95 8917 FBE8 5004 F0FA D051 576D"; } ];
   };
   cynerd = {
     name = "Karel Kočí";
     email = "cynerd@email.cz";
     github = "Cynerd";
     githubId = 3811900;
-    keys = [{fingerprint = "2B1F 70F9 5F1B 48DA 2265 A7FA A6BC 8B8C EB31 659B";}];
+    keys = [ { fingerprint = "2B1F 70F9 5F1B 48DA 2265 A7FA A6BC 8B8C EB31 659B"; } ];
   };
   cyntheticfox = {
     email = "cyntheticfox@gh0st.sh";
     github = "cyntheticfox";
     githubId = 17628961;
-    keys = [{fingerprint = "73C1 C5DF 51E7 BB92 85E9  A262 5960 278C E235 F821";}];
+    keys = [ { fingerprint = "73C1 C5DF 51E7 BB92 85E9  A262 5960 278C E235 F821"; } ];
     matrix = "@houstdav000:gh0st.ems.host";
     name = "Cynthia Fox";
   };
@@ -5704,8 +5704,8 @@ List of active NixOS maintainers.
     githubId = 2217136;
     name = "Ștefan D. Mihăilă";
     keys = [
-      {fingerprint = "CBC9 C7CC 51F0 4A61 3901 C723 6E68 A39B F16A 3ECB";}
-      {fingerprint = "7EAB 1447 5BBA 7DDE 7092 7276 6220 AD78 4622 0A52";}
+      { fingerprint = "CBC9 C7CC 51F0 4A61 3901 C723 6E68 A39B F16A 3ECB"; }
+      { fingerprint = "7EAB 1447 5BBA 7DDE 7092 7276 6220 AD78 4622 0A52"; }
     ];
   };
   cyplo = {
@@ -5737,7 +5737,7 @@ List of active NixOS maintainers.
     github = "d-goldin";
     githubId = 43349662;
     name = "Dima";
-    keys = [{fingerprint = "1C4E F4FE 7F8E D8B7 1E88 CCDF BAB1 D15F B7B4 D4CE";}];
+    keys = [ { fingerprint = "1C4E F4FE 7F8E D8B7 1E88 CCDF BAB1 D15F B7B4 D4CE"; } ];
   };
   d3vil0p3r = {
     name = "Antonio Voza";
@@ -5775,7 +5775,7 @@ List of active NixOS maintainers.
     github = "0xda157";
     githubId = 153149335;
     name = "0xda157";
-    keys = [{fingerprint = "5A66 FF95 36DE B501 DDD2  1647 B7AC 1B10 365D 45FF";}];
+    keys = [ { fingerprint = "5A66 FF95 36DE B501 DDD2  1647 B7AC 1B10 365D 45FF"; } ];
   };
   dabao1955 = {
     email = "dabao1955@163.com";
@@ -5806,7 +5806,7 @@ List of active NixOS maintainers.
     github = "DAlperin";
     githubId = 16063713;
     name = "Dov Alperin";
-    keys = [{fingerprint = "4EED 5096 B925 86FA 1101  6673 7F2C 07B9 1B52 BB61";}];
+    keys = [ { fingerprint = "4EED 5096 B925 86FA 1101  6673 7F2C 07B9 1B52 BB61"; } ];
   };
   damhiya = {
     name = "SoonWon Moon";
@@ -5844,7 +5844,7 @@ List of active NixOS maintainers.
     github = "danberdev";
     githubId = 13893528;
     name = "Daniil Berendeev";
-    keys = [{fingerprint = "60D7 0EE0 3BD4 A415 B255  1938 6556 0668 006B 4906";}];
+    keys = [ { fingerprint = "60D7 0EE0 3BD4 A415 B255  1938 6556 0668 006B 4906"; } ];
   };
   danbulant = {
     name = "Daniel Bulant";
@@ -5857,7 +5857,7 @@ List of active NixOS maintainers.
     email = "djc@djc.id.au";
     github = "danc86";
     githubId = 398575;
-    keys = [{fingerprint = "1C56 01F1 D70A B56F EABB  6BC0 26B5 AA2F DAF2 F30A";}];
+    keys = [ { fingerprint = "1C56 01F1 D70A B56F EABB  6BC0 26B5 AA2F DAF2 F30A"; } ];
   };
   dancek = {
     email = "hannu.hartikainen@gmail.com";
@@ -5974,7 +5974,7 @@ List of active NixOS maintainers.
     matrix = "@danth:danth.me";
     github = "danth";
     githubId = 28959268;
-    keys = [{fingerprint = "4779 D1D5 3C97 2EAE 34A5  ED3D D8AF C4BF 0567 0F9D";}];
+    keys = [ { fingerprint = "4779 D1D5 3C97 2EAE 34A5  ED3D D8AF C4BF 0567 0F9D"; } ];
   };
   dariof4 = {
     name = "dariof4";
@@ -6030,7 +6030,7 @@ List of active NixOS maintainers.
     email = "dasisdormax@mailbox.org";
     github = "dasisdormax";
     githubId = 3714905;
-    keys = [{fingerprint = "E59B A198 61B0 A9ED C1FA  3FB2 02BA 0D44 80CA 6C44";}];
+    keys = [ { fingerprint = "E59B A198 61B0 A9ED C1FA  3FB2 02BA 0D44 80CA 6C44"; } ];
     name = "Maximilian Wende";
   };
   dasj19 = {
@@ -6067,7 +6067,7 @@ List of active NixOS maintainers.
     githubId = 28595242;
     name = "DataHearth";
     keys = [
-      {fingerprint = "E8F9 0B80 908E 723D 0EDF  0916 5803 CDA5 9C26 A96A";}
+      { fingerprint = "E8F9 0B80 908E 723D 0EDF  0916 5803 CDA5 9C26 A96A"; }
     ];
   };
   datosh = {
@@ -6160,7 +6160,7 @@ List of active NixOS maintainers.
     github = "davidtwco";
     githubId = 1295100;
     name = "David Wood";
-    keys = [{fingerprint = "5B08 313C 6853 E5BF FA91  A817 0176 0B4F 9F53 F154";}];
+    keys = [ { fingerprint = "5B08 313C 6853 E5BF FA91  A817 0176 0B4F 9F53 F154"; } ];
   };
   davidweisse = {
     name = "David Weiße";
@@ -6238,7 +6238,7 @@ List of active NixOS maintainers.
     github = "dbirks";
     githubId = 7545665;
     name = "David Birks";
-    keys = [{fingerprint = "B26F 9AD8 DA20 3392 EF87  C61A BB99 9F83 D9A1 9A36";}];
+    keys = [ { fingerprint = "B26F 9AD8 DA20 3392 EF87  C61A BB99 9F83 D9A1 9A36"; } ];
   };
   dblsaiko = {
     email = "me@dblsaiko.net";
@@ -6263,7 +6263,7 @@ List of active NixOS maintainers.
     github = "dbrgn";
     githubId = 105168;
     name = "Danilo B.";
-    keys = [{fingerprint = "20EE 002D 778A E197 EF7D  0D2C B993 FF98 A90C 9AB1";}];
+    keys = [ { fingerprint = "20EE 002D 778A E197 EF7D  0D2C B993 FF98 A90C 9AB1"; } ];
   };
   dbrock = {
     email = "daniel@brockman.se";
@@ -6316,14 +6316,14 @@ List of active NixOS maintainers.
     email = "dearrude@tfwno.gf";
     github = "DearRude";
     githubId = 30749142;
-    keys = [{fingerprint = "4E35 F2E5 2132 D654 E815  A672 DB2C BC24 2868 6000";}];
+    keys = [ { fingerprint = "4E35 F2E5 2132 D654 E815  A672 DB2C BC24 2868 6000"; } ];
   };
   debling = {
     name = "Denilson S. Ebling";
     email = "d.ebling8@gmail.com";
     github = "debling";
     githubId = 32403873;
-    keys = [{fingerprint = "3EDD 9C88 B0F2 58F8 C25F  5D2C CCBC 8AA1 AF06 2142";}];
+    keys = [ { fingerprint = "3EDD 9C88 B0F2 58F8 C25F  5D2C CCBC 8AA1 AF06 2142"; } ];
   };
   debtquity = {
     name = "Darren Rambaud";
@@ -6342,7 +6342,7 @@ List of active NixOS maintainers.
     github = "deeengan";
     githubId = 87693324;
     name = "Dee Engan";
-    keys = [{fingerprint = "9C24 79F5 F0CE 48F4 00EE  4A5B B8ED 46EB 468B F72D";}];
+    keys = [ { fingerprint = "9C24 79F5 F0CE 48F4 00EE  4A5B B8ED 46EB 468B F72D"; } ];
   };
   deej-io = {
     email = "me@deej.io";
@@ -6350,14 +6350,14 @@ List of active NixOS maintainers.
     githubId = 7419862;
     name = "Daniel Rollins";
     matrix = "@deej-io:matrix.org";
-    keys = [{fingerprint = "A0BE BED3 A3A0 7127 1411 6234 6830 B0AE 30DD 38DB";}];
+    keys = [ { fingerprint = "A0BE BED3 A3A0 7127 1411 6234 6830 B0AE 30DD 38DB"; } ];
   };
   deejayem = {
     email = "nixpkgs.bu5hq@simplelogin.com";
     github = "deejayem";
     githubId = 2564003;
     name = "David Morgan";
-    keys = [{fingerprint = "9B43 6B14 77A8 79C2 6CDB  6604 C171 2510 02C2 00F2";}];
+    keys = [ { fingerprint = "9B43 6B14 77A8 79C2 6CDB  6604 C171 2510 02C2 00F2"; } ];
   };
   deekahy = {
     email = "Lennart.Diego.Kahn@gmail.com";
@@ -6424,7 +6424,7 @@ List of active NixOS maintainers.
     matrix = "@delafthi:matrix.org";
     github = "delafthi";
     githubId = 50531499;
-    keys = [{fingerprint = "6DBB 0BB9 AEE6 2C2A 8059  7E1C 0092 6686 9818 63CB";}];
+    keys = [ { fingerprint = "6DBB 0BB9 AEE6 2C2A 8059  7E1C 0092 6686 9818 63CB"; } ];
   };
   delehef = {
     name = "Franklin Delehelle";
@@ -6791,7 +6791,7 @@ List of active NixOS maintainers.
     matrix = "@dtc:diogotc.com";
     github = "diogotcorreia";
     githubId = 7467891;
-    keys = [{fingerprint = "111F 91B7 5F61 99D8 985B  4C70 12CF 31FD FF17 2B77";}];
+    keys = [ { fingerprint = "111F 91B7 5F61 99D8 985B  4C70 12CF 31FD FF17 2B77"; } ];
   };
   diogox = {
     name = "Diogo Xavier";
@@ -6833,14 +6833,14 @@ List of active NixOS maintainers.
     email = "hello@ditsuke.com";
     github = "ditsuke";
     githubId = 72784348;
-    keys = [{fingerprint = "8FD2 153F 4889 541A 54F1  E09E 71B6 C31C 8A5A 9D21";}];
+    keys = [ { fingerprint = "8FD2 153F 4889 541A 54F1  E09E 71B6 C31C 8A5A 9D21"; } ];
   };
   dixslyf = {
     name = "Dixon Sean Low Yan Feng";
     email = "dixonseanlow@protonmail.com";
     github = "dixslyf";
     githubId = 56017218;
-    keys = [{fingerprint = "E6F4 BFB4 8DE3 893F 68FC  A15F FF5F 4B30 A41B BAC8";}];
+    keys = [ { fingerprint = "E6F4 BFB4 8DE3 893F 68FC  A15F FF5F 4B30 A41B BAC8"; } ];
   };
   Djabx = {
     email = "alexandre@badez.eu";
@@ -7005,19 +7005,19 @@ List of active NixOS maintainers.
     github = "donovanglover";
     githubId = 2374245;
     name = "Donovan Glover";
-    keys = [{fingerprint = "EE7D 158E F9E7 660E 0C33  86B2 8FC5 F7D9 0A5D 8F4D";}];
+    keys = [ { fingerprint = "EE7D 158E F9E7 660E 0C33  86B2 8FC5 F7D9 0A5D 8F4D"; } ];
   };
   dopplerian = {
     name = "Dopplerian";
     github = "Dopplerian";
     githubId = 53937537;
-    keys = [{fingerprint = "BBC4 C071 516B A147 8D07  F9DC D2FD E6EC 2E8C 2BF4";}];
+    keys = [ { fingerprint = "BBC4 C071 516B A147 8D07  F9DC D2FD E6EC 2E8C 2BF4"; } ];
   };
   doprz = {
     name = "Diego Perez";
     github = "doprz";
     githubId = 52579214;
-    keys = [{fingerprint = "B423 DDC0 5EAC 14B4 67A6  F826 0323 AA44 BA23 6DF7";}];
+    keys = [ { fingerprint = "B423 DDC0 5EAC 14B4 67A6  F826 0323 AA44 BA23 6DF7"; } ];
   };
   doronbehar = {
     email = "me@doronbehar.com";
@@ -7049,7 +7049,7 @@ List of active NixOS maintainers.
     github = "dottedmag";
     githubId = 16120;
     name = "Misha Gusarov";
-    keys = [{fingerprint = "A8DF 1326 9E5D 9A38 E57C  FAC2 9D20 F650 3E33 8888";}];
+    keys = [ { fingerprint = "A8DF 1326 9E5D 9A38 E57C  FAC2 9D20 F650 3E33 8888"; } ];
   };
   dottybot = {
     name = "Scala Organization (dottybot)";
@@ -7075,7 +7075,7 @@ List of active NixOS maintainers.
     githubId = 9209;
     matrix = "@dpc:matrix.org";
     name = "Dawid Ciężarkiewicz";
-    keys = [{fingerprint = "0402 11D2 0830 2D71 5792 8197 86BB 1D5B 5575 7D38";}];
+    keys = [ { fingerprint = "0402 11D2 0830 2D71 5792 8197 86BB 1D5B 5575 7D38"; } ];
   };
   DPDmancul = {
     name = "Davide Peressoni";
@@ -7095,14 +7095,14 @@ List of active NixOS maintainers.
     github = "dr460nf1r3";
     githubId = 12834713;
     name = "Nico Jensch";
-    keys = [{fingerprint = "D245 D484 F357 8CB1 7FD6  DA6B 67DB 29BF F3C9 6757";}];
+    keys = [ { fingerprint = "D245 D484 F357 8CB1 7FD6  DA6B 67DB 29BF F3C9 6757"; } ];
   };
   drafolin = {
     email = "derg@drafolin.ch";
     github = "drafolin";
     githubId = 66629792;
     name = "Dråfølin";
-    keys = [{fingerprint = "CAE2 9E73 0691 0AE9 1BD1  3D72 91A9 5557 C50B 4D3E";}];
+    keys = [ { fingerprint = "CAE2 9E73 0691 0AE9 1BD1  3D72 91A9 5557 C50B 4D3E"; } ];
   };
   dragonginger = {
     email = "dragonginger10@gmail.com";
@@ -7175,7 +7175,7 @@ List of active NixOS maintainers.
     github = "drperceptron";
     githubId = 92106371;
     name = "Dr Perceptron";
-    keys = [{fingerprint = "7E38 89D9 B1A8 B381 C8DE  A15F 95EB 6DFF 26D1 CEB0";}];
+    keys = [ { fingerprint = "7E38 89D9 B1A8 B381 C8DE  A15F 95EB 6DFF 26D1 CEB0"; } ];
   };
   DrSensor = {
     name = "Fahmi Akbar Wildana";
@@ -7190,7 +7190,7 @@ List of active NixOS maintainers.
     matrix = "@drupol:matrix.org";
     github = "drupol";
     githubId = 252042;
-    keys = [{fingerprint = "85F3 72DF 4AF3 EF13 ED34  72A3 0AAF 2901 E804 0715";}];
+    keys = [ { fingerprint = "85F3 72DF 4AF3 EF13 ED34  72A3 0AAF 2901 E804 0715"; } ];
   };
   DrymarchonShaun = {
     name = "Shaun";
@@ -7209,14 +7209,14 @@ List of active NixOS maintainers.
     email = "daniel.salwasser@outlook.com";
     github = "dsalwasser";
     githubId = 148379503;
-    keys = [{fingerprint = "DBA9 AE6B 84A9 C08E C4AD  1E46 6CD2 0B2D 0655 BDF6";}];
+    keys = [ { fingerprint = "DBA9 AE6B 84A9 C08E C4AD  1E46 6CD2 0B2D 0655 BDF6"; } ];
   };
   dschrempf = {
     name = "Dominik Schrempf";
     email = "dominik.schrempf@gmail.com";
     github = "dschrempf";
     githubId = 5596239;
-    keys = [{fingerprint = "62BC E2BD 49DF ECC7 35C7  E153 875F 2BCF 163F 1B29";}];
+    keys = [ { fingerprint = "62BC E2BD 49DF ECC7 35C7  E153 875F 2BCF 163F 1B29"; } ];
   };
   dseelp = {
     name = "dsee";
@@ -7259,7 +7259,7 @@ List of active NixOS maintainers.
     matrix = "@dani0854:matrix.org";
     github = "dani0854";
     githubId = 32674935;
-    keys = [{fingerprint = "E033 FE26 0E62 224B B35C  75C9 DE8B 9CED 0696 C600";}];
+    keys = [ { fingerprint = "E033 FE26 0E62 224B B35C  75C9 DE8B 9CED 0696 C600"; } ];
   };
   dsymbol = {
     name = "dsymbol";
@@ -7271,7 +7271,7 @@ List of active NixOS maintainers.
     github = "dtomvan";
     githubId = 51440893;
     name = "Tom van Dijk";
-    keys = [{fingerprint = "D044 F07B 8863 B681 26BD  79FE 7A98 4C82 07AD BA51";}];
+    keys = [ { fingerprint = "D044 F07B 8863 B681 26BD  79FE 7A98 4C82 07AD BA51"; } ];
   };
   dtvillafana = {
     github = "dtvillafana";
@@ -7283,7 +7283,7 @@ List of active NixOS maintainers.
     github = "dudeofawesome";
     githubId = 1683595;
     name = "Louis Orleans";
-    keys = [{fingerprint = "llSOkL8Tn5+LOmWa4PDci+dQXZIRy11NSumDiFzNkAM";}];
+    keys = [ { fingerprint = "llSOkL8Tn5+LOmWa4PDci+dQXZIRy11NSumDiFzNkAM"; } ];
   };
   dukc = {
     email = "ajieskola@gmail.com";
@@ -7297,8 +7297,8 @@ List of active NixOS maintainers.
     githubId = 1749762;
     name = "Mikhail Klementev";
     keys = [
-      {fingerprint = "5AC8 C9A1 68C7 9451 1A91  2295 C990 5BA7 2B5E 02BB";}
-      {fingerprint = "5DD7 C6F6 0630 F08E DAE7  4711 1525 585D 1B43 C62A";}
+      { fingerprint = "5AC8 C9A1 68C7 9451 1A91  2295 C990 5BA7 2B5E 02BB"; }
+      { fingerprint = "5DD7 C6F6 0630 F08E DAE7  4711 1525 585D 1B43 C62A"; }
     ];
   };
   dunxen = {
@@ -7307,7 +7307,7 @@ List of active NixOS maintainers.
     github = "dunxen";
     githubId = 3072149;
     name = "Duncan Dean";
-    keys = [{fingerprint = "9484 44FC E03B 05BA 5AB0  591E C37B 1C1D 44C7 86EE";}];
+    keys = [ { fingerprint = "9484 44FC E03B 05BA 5AB0  591E C37B 1C1D 44C7 86EE"; } ];
   };
   DuskyElf = {
     name = "jan Lemata";
@@ -7319,14 +7319,14 @@ List of active NixOS maintainers.
     email = "i.am@kennethtan.xyz";
     github = "dustyhorizon";
     githubId = 4987132;
-    keys = [{fingerprint = "1021 2207 286B F15B 0CF1  C5EA D70C C9F5 CEF4 EEB8";}];
+    keys = [ { fingerprint = "1021 2207 286B F15B 0CF1  C5EA D70C C9F5 CEF4 EEB8"; } ];
   };
   DutchGerman = {
     name = "Stefan Visser";
     email = "stefan.visser@apm-ecampus.de";
     github = "DutchGerman";
     githubId = 60694691;
-    keys = [{fingerprint = "A7C9 3DC7 E891 046A 980F  2063 F222 A13B 2053 27A5";}];
+    keys = [ { fingerprint = "A7C9 3DC7 E891 046A 980F  2063 F222 A13B 2053 27A5"; } ];
   };
   dvaerum = {
     email = "nixpkgs-maintainer@varum.dk";
@@ -7363,7 +7363,7 @@ List of active NixOS maintainers.
     email = "daw@hey.com";
     github = "dwoffinden";
     githubId = 1432131;
-    keys = [{fingerprint = "46FC 889E BC38 100E 51E8  3245 F3EA 503B 360F BD40";}];
+    keys = [ { fingerprint = "46FC 889E BC38 100E 51E8  3245 F3EA 503B 360F BD40"; } ];
     matrix = "@dwoffinden:matrix.org";
     name = "Daniel Woffinden";
   };
@@ -7458,7 +7458,7 @@ List of active NixOS maintainers.
     github = "e1mo";
     githubId = 61651268;
     name = "Nina Fromm";
-    keys = [{fingerprint = "67BE E563 43B6 420D 550E  DF2A 6D61 7FD0 A85B AADA";}];
+    keys = [ { fingerprint = "67BE E563 43B6 420D 550E  DF2A 6D61 7FD0 A85B AADA"; } ];
   };
   eadwu = {
     email = "edmund.wu@protonmail.com";
@@ -7501,7 +7501,7 @@ List of active NixOS maintainers.
     github = "ebbertd";
     githubId = 20522234;
     name = "Daniel Ebbert";
-    keys = [{fingerprint = "E765 FCA3 D9BF 7FDB 856E  AD73 47BC 1559 27CB B9C7";}];
+    keys = [ { fingerprint = "E765 FCA3 D9BF 7FDB 856E  AD73 47BC 1559 27CB B9C7"; } ];
   };
   ecklf = {
     email = "ecklf@icloud.com";
@@ -7537,7 +7537,7 @@ List of active NixOS maintainers.
     github = "eddsteel";
     githubId = 206872;
     name = "Edd Steel";
-    keys = [{fingerprint = "1BE8 48D7 6C7C 4C51 349D  DDCC 3362 0159 D403 85A0";}];
+    keys = [ { fingerprint = "1BE8 48D7 6C7C 4C51 349D  DDCC 3362 0159 D403 85A0"; } ];
   };
   edef = {
     email = "edef@edef.eu";
@@ -7563,7 +7563,7 @@ List of active NixOS maintainers.
     matrix = "@edgar.vincent:matrix.org";
     github = "edgar-vincent";
     githubId = 63352906;
-    keys = [{fingerprint = "922F CA48 5FDB 20B1 ED1B  A61F 284D 11D3 33C4 D21B";}];
+    keys = [ { fingerprint = "922F CA48 5FDB 20B1 ED1B  A61F 284D 11D3 33C4 D21B"; } ];
   };
   edlimerkaj = {
     name = "Edli Merkaj";
@@ -7575,7 +7575,7 @@ List of active NixOS maintainers.
     email = "ericdrex@gmail.com";
     github = "edrex";
     githubId = 14615;
-    keys = [{fingerprint = "AC47 2CCC 9867 4644 A9CF  EB28 1C5C 1ED0 9F66 6824";}];
+    keys = [ { fingerprint = "AC47 2CCC 9867 4644 A9CF  EB28 1C5C 1ED0 9F66 6824"; } ];
     matrix = "@edrex:matrix.org";
     name = "Eric Drechsel";
   };
@@ -7856,7 +7856,7 @@ List of active NixOS maintainers.
     github = "emiliaaah";
     githubId = 55017867;
     name = "Emilia";
-    keys = [{fingerprint = "F772 3569 4B43 B599 73C2  A931 1EFB E941 B89B B810";}];
+    keys = [ { fingerprint = "F772 3569 4B43 B599 73C2  A931 1EFB E941 B89B B810"; } ];
   };
   emilioziniades = {
     email = "emilioziniades@protonmail.com";
@@ -7875,7 +7875,7 @@ List of active NixOS maintainers.
     github = "emily-lavender";
     githubId = 253398252;
     name = "Emily Lavender";
-    keys = [{fingerprint = "3572 DE50 D71C 7DD7 1B48 8831 A7EF 615A 2AB9 1EE7";}];
+    keys = [ { fingerprint = "3572 DE50 D71C 7DD7 1B48 8831 A7EF 615A 2AB9 1EE7"; } ];
   };
   emilylange = {
     email = "nix@emilylange.de";
@@ -7981,7 +7981,7 @@ List of active NixOS maintainers.
     email = "eownerdead@disroot.org";
     github = "eownerdead";
     githubId = 141208772;
-    keys = [{fingerprint = "4715 17D6 2495 A273 4DDB  5661 009E 5630 5CA5 4D63";}];
+    keys = [ { fingerprint = "4715 17D6 2495 A273 4DDB  5661 009E 5630 5CA5 4D63"; } ];
   };
   eperuffo = {
     email = "info@emanueleperuffo.com";
@@ -8018,7 +8018,7 @@ List of active NixOS maintainers.
     github = "er0k";
     githubId = 916239;
     name = "er0k";
-    keys = [{fingerprint = "60DE 4570 2E31 81A2 AF87  F075 B005 BA3C 8EE8 108D";}];
+    keys = [ { fingerprint = "60DE 4570 2E31 81A2 AF87  F075 B005 BA3C 8EE8 108D"; } ];
   };
   eraserhd = {
     email = "jason.m.felice@gmail.com";
@@ -8031,7 +8031,7 @@ List of active NixOS maintainers.
     github = "erdnaxe";
     githubId = 2663216;
     name = "Alexandre Iooss";
-    keys = [{fingerprint = "2D37 1AD2 7E2B BC77 97E1  B759 6C79 278F 3FCD CC02";}];
+    keys = [ { fingerprint = "2D37 1AD2 7E2B BC77 97E1  B759 6C79 278F 3FCD CC02"; } ];
   };
   ereslibre = {
     email = "ereslibre@ereslibre.es";
@@ -8071,7 +8071,7 @@ List of active NixOS maintainers.
     github = "erictapen";
     githubId = 11532355;
     name = "Kerstin Humm";
-    keys = [{fingerprint = "F178 B4B4 6165 6D1B 7C15  B55D 4029 3358 C7B9 326B";}];
+    keys = [ { fingerprint = "F178 B4B4 6165 6D1B 7C15  B55D 4029 3358 C7B9 326B"; } ];
   };
   ericthemagician = {
     email = "eric@ericyen.com";
@@ -8104,7 +8104,7 @@ List of active NixOS maintainers.
     email = "erikeah@protonmail.com";
     github = "erikeah";
     githubId = 11900869;
-    keys = [{fingerprint = "4142 0380 C7F8 BCDA CC9E  7ABA 0FF3 076B 71F2 5DEF";}];
+    keys = [ { fingerprint = "4142 0380 C7F8 BCDA CC9E  7ABA 0FF3 076B 71F2 5DEF"; } ];
     name = "Erik Alonso";
   };
   erikryb = {
@@ -8122,7 +8122,7 @@ List of active NixOS maintainers.
   eripa = {
     name = "Eric Ripa";
     email = "eric@ripa.io";
-    keys = [{fingerprint = "L2IODNAzlzi0tkpCy4LHixqMUhkEas9D3+mo4a+PQZg";}];
+    keys = [ { fingerprint = "L2IODNAzlzi0tkpCy4LHixqMUhkEas9D3+mo4a+PQZg"; } ];
     github = "eripa";
     githubId = 1429673;
   };
@@ -8135,7 +8135,7 @@ List of active NixOS maintainers.
   erooke = {
     email = "ethan@roo.ke";
     name = "Ethan Rooke";
-    keys = [{fingerprint = "B66B EB9F 6111 E44B 7588  8240 B287 4A77 049A 5923";}];
+    keys = [ { fingerprint = "B66B EB9F 6111 E44B 7588  8240 B287 4A77 049A 5923"; } ];
     github = "erooke";
     githubId = 46689793;
     matrix = "@ethan:roo.ke";
@@ -8184,7 +8184,7 @@ List of active NixOS maintainers.
     email = "esrh@esrh.me";
     github = "eshrh";
     githubId = 16175276;
-    keys = [{fingerprint = "E4CE B0F0 B2EC 09A3 9678  F294 CC7A 7E3C 6CF3 1343";}];
+    keys = [ { fingerprint = "E4CE B0F0 B2EC 09A3 9678  F294 CC7A 7E3C 6CF3 1343"; } ];
   };
   EstebanMacanek = {
     name = "Esteban Macanek";
@@ -8198,8 +8198,8 @@ List of active NixOS maintainers.
     githubId = 60861925;
     name = "Ethan Carter Edwards";
     keys = [
-      {fingerprint = "0E69 0F46 3457 D812 3387  C978 F93D DAFA 26EF 2458";}
-      {fingerprint = "2E51 F618 39D1 FA94 7A73  00C2 34C0 4305 D581 DBFE";}
+      { fingerprint = "0E69 0F46 3457 D812 3387  C978 F93D DAFA 26EF 2458"; }
+      { fingerprint = "2E51 F618 39D1 FA94 7A73  00C2 34C0 4305 D581 DBFE"; }
     ];
   };
   ethercrow = {
@@ -8239,7 +8239,7 @@ List of active NixOS maintainers.
     github = "etu";
     githubId = 461970;
     name = "Elis Hirwing";
-    keys = [{fingerprint = "67FE 98F2 8C44 CF22 1828  E12F D57E FA62 5C9A 925F";}];
+    keys = [ { fingerprint = "67FE 98F2 8C44 CF22 1828  E12F D57E FA62 5C9A 925F"; } ];
   };
   etwas = {
     email = "ein@etwas.me";
@@ -8283,7 +8283,7 @@ List of active NixOS maintainers.
     matrix = "@evalexpr:matrix.org";
     github = "evalexpr";
     githubId = 23485511;
-    keys = [{fingerprint = "8129 5B85 9C5A F703 C2F4  1E29 2D1D 402E 1776 3DD6";}];
+    keys = [ { fingerprint = "8129 5B85 9C5A F703 C2F4  1E29 2D1D 402E 1776 3DD6"; } ];
   };
   evan-goode = {
     email = "mail@evangoo.de";
@@ -8340,7 +8340,7 @@ List of active NixOS maintainers.
     github = "evilbulgarian";
     githubId = 1960413;
     name = "Vladi Gergov";
-    keys = [{fingerprint = "50D5 67C5 D693 15A2 76F5  5634 3758 5F3C A9EC BFA4";}];
+    keys = [ { fingerprint = "50D5 67C5 D693 15A2 76F5  5634 3758 5F3C A9EC BFA4"; } ];
   };
   evilmav = {
     email = "elenskiy.ilya@gmail.com";
@@ -8426,7 +8426,7 @@ List of active NixOS maintainers.
     email = "endermanbugzjfc@gmail.com";
     github = "Ezjfc";
     githubId = 175898536;
-    keys = [{fingerprint = "4319 2667 85A9 E6BD 9A84  4BC7 1313 15C2 0524 200C";}];
+    keys = [ { fingerprint = "4319 2667 85A9 E6BD 9A84  4BC7 1313 15C2 0524 200C"; } ];
   };
   ezratweaver = {
     name = "Ezra Weaver";
@@ -8480,7 +8480,7 @@ List of active NixOS maintainers.
     name = "Fabian Affolter";
     github = "fabaff";
     githubId = 116184;
-    keys = [{fingerprint = "2F6C 930F D3C4 7E38 6AFA  4EB4 E23C D2DD 36A4 397F";}];
+    keys = [ { fingerprint = "2F6C 930F D3C4 7E38 6AFA  4EB4 E23C D2DD 36A4 397F"; } ];
   };
   fabiangd = {
     email = "fabian.g.droege@gmail.com";
@@ -8493,7 +8493,7 @@ List of active NixOS maintainers.
     github = "fabianhauser";
     githubId = 368799;
     name = "Fabian Hauser";
-    keys = [{fingerprint = "50B7 11F4 3DFD 2018 DCE6  E8D0 8A52 A140 BEBF 7D2C";}];
+    keys = [ { fingerprint = "50B7 11F4 3DFD 2018 DCE6  E8D0 8A52 A140 BEBF 7D2C"; } ];
   };
   fabianhjr = {
     email = "fabianhjr@protonmail.com";
@@ -8519,7 +8519,7 @@ List of active NixOS maintainers.
     github = "fangpenlin";
     githubId = 201615;
     name = "Fang-Pen Lin";
-    keys = [{fingerprint = "7130 3454 A7CD 0F0A 941A  F9A3 2A26 9964 AD29 2131";}];
+    keys = [ { fingerprint = "7130 3454 A7CD 0F0A 941A  F9A3 2A26 9964 AD29 2131"; } ];
   };
   farcaller = {
     name = "Vladimir Pouzanov";
@@ -8550,7 +8550,7 @@ List of active NixOS maintainers.
     github = "fauxmight";
     githubId = 53975399;
     name = "A Frederick Christensen";
-    keys = [{fingerprint = "5A49 F4F9 3EDC 21E9 B7CC  4E94 9EEF 4142 5355 8AC4";}];
+    keys = [ { fingerprint = "5A49 F4F9 3EDC 21E9 B7CC  4E94 9EEF 4142 5355 8AC4"; } ];
   };
   fayash = {
     email = "akafayash@icloud.com";
@@ -8636,7 +8636,7 @@ List of active NixOS maintainers.
     matrix = "@nicof2000:matrix.org";
     github = "felbinger";
     githubId = 26925347;
-    keys = [{fingerprint = "0797 D238 9769 CA1E 57B7 2ED9 2BA7 8116 87C9 0DE4";}];
+    keys = [ { fingerprint = "0797 D238 9769 CA1E 57B7 2ED9 2BA7 8116 87C9 0DE4"; } ];
   };
   felipe-9 = {
     name = "Felipe Pinto";
@@ -8644,8 +8644,8 @@ List of active NixOS maintainers.
     github = "Felipe-9";
     githubId = 32753781;
     keys = [
-      {fingerprint = "1533 0D57 3312 0936 AB38  3C9B 7D36 1E4B 83CD AEFB";}
-      {fingerprint = "2BD0 AD01 F91D A0DC 47DF  0AEE 7AA1 649F 6B71 42F2";}
+      { fingerprint = "1533 0D57 3312 0936 AB38  3C9B 7D36 1E4B 83CD AEFB"; }
+      { fingerprint = "2BD0 AD01 F91D A0DC 47DF  0AEE 7AA1 649F 6B71 42F2"; }
     ];
   };
   felipeqq2 = {
@@ -8653,7 +8653,7 @@ List of active NixOS maintainers.
     email = "nixpkgs@felipeqq2.rocks";
     github = "felipeqq2";
     githubId = 71830138;
-    keys = [{fingerprint = "7391 BF2D A2C3 B2C9 BE25  ACA9 C7A7 4616 F302 5DF4";}];
+    keys = [ { fingerprint = "7391 BF2D A2C3 B2C9 BE25  ACA9 C7A7 4616 F302 5DF4"; } ];
     matrix = "@felipeqq2:pub.solar";
   };
   felissedano = {
@@ -8709,7 +8709,7 @@ List of active NixOS maintainers.
         # historical
         fingerprint = "6AB3 7A28 5420 9A41 82D9  0068 910A CB9F 6BD2 6F58";
       }
-      {fingerprint = "7E08 6842 0934 AA1D 6821  1F2A 671E 39E6 744C 807D";}
+      { fingerprint = "7E08 6842 0934 AA1D 6821  1F2A 671E 39E6 744C 807D"; }
     ];
   };
   fernsehmuell = {
@@ -8751,9 +8751,9 @@ List of active NixOS maintainers.
     github = "fidgetingbits";
     githubId = 13679876;
     keys = [
-      {fingerprint = "U+vNNrQxJRj3NPu9EoD0LFZssRbk6LBg4YPN5nFvQvs";}
-      {fingerprint = "lX5ewVcaQLxuzqI92gujs3jFNki4d8qF+PATexMijoQ";}
-      {fingerprint = "elY15tXap1tddxbBVoUoAioe1u0RDWti5rc9cauSmwo";}
+      { fingerprint = "U+vNNrQxJRj3NPu9EoD0LFZssRbk6LBg4YPN5nFvQvs"; }
+      { fingerprint = "lX5ewVcaQLxuzqI92gujs3jFNki4d8qF+PATexMijoQ"; }
+      { fingerprint = "elY15tXap1tddxbBVoUoAioe1u0RDWti5rc9cauSmwo"; }
     ];
   };
   figboy9 = {
@@ -8855,7 +8855,7 @@ List of active NixOS maintainers.
     github = "Flakebi";
     githubId = 6499211;
     name = "Sebastian Neubauer";
-    keys = [{fingerprint = "2F93 661D AC17 EA98 A104  F780 ECC7 55EE 583C 1672";}];
+    keys = [ { fingerprint = "2F93 661D AC17 EA98 A104  F780 ECC7 55EE 583C 1672"; } ];
   };
   FlameFlag = {
     name = "FlameFlag";
@@ -8996,7 +8996,7 @@ List of active NixOS maintainers.
     github = "fnune";
     githubId = 16181067;
     name = "Fausto Núñez Alberro";
-    keys = [{fingerprint = "668E 01D1 B129 3F42 0A0F  933A C880 6451 94A2 D562";}];
+    keys = [ { fingerprint = "668E 01D1 B129 3F42 0A0F  933A C880 6451 94A2 D562"; } ];
   };
   fooker = {
     email = "fooker@lab.sh";
@@ -9009,7 +9009,7 @@ List of active NixOS maintainers.
     github = "foolnotion";
     githubId = 844222;
     name = "Bogdan Burlacu";
-    keys = [{fingerprint = "B722 6464 838F 8BDB 2BEA  C8C8 5B0E FDDF BA81 6105";}];
+    keys = [ { fingerprint = "B722 6464 838F 8BDB 2BEA  C8C8 5B0E FDDF BA81 6105"; } ];
   };
   Forden = {
     email = "forden@zuku.tech";
@@ -9040,7 +9040,7 @@ List of active NixOS maintainers.
     github = "fpletz";
     githubId = 114159;
     name = "Franz Pletz";
-    keys = [{fingerprint = "8A39 615D CE78 AF08 2E23  F303 846F DED7 7926 17B4";}];
+    keys = [ { fingerprint = "8A39 615D CE78 AF08 2E23  F303 846F DED7 7926 17B4"; } ];
   };
   fps = {
     email = "mista.tapas@gmx.net";
@@ -9176,7 +9176,7 @@ List of active NixOS maintainers.
     githubId = 10263813;
     name = "Dominic Shelton";
     matrix = "@frogamic:beeper.com";
-    keys = [{fingerprint = "779A 7CA8 D51C C53A 9C51  43F7 AAE0 70F0 67EC 00A5";}];
+    keys = [ { fingerprint = "779A 7CA8 D51C C53A 9C51  43F7 AAE0 70F0 67EC 00A5"; } ];
   };
   frontear = {
     name = "Ali Rizvi";
@@ -9184,7 +9184,7 @@ List of active NixOS maintainers.
     matrix = "@frontear:matrix.org";
     github = "Frontear";
     githubId = 31909298;
-    keys = [{fingerprint = "6A25 DEBE 41DB 0C15 3AB5  BB34 5290 E18B 8705 1A83";}];
+    keys = [ { fingerprint = "6A25 DEBE 41DB 0C15 3AB5  BB34 5290 E18B 8705 1A83"; } ];
   };
   frontsideair = {
     email = "photonia@gmail.com";
@@ -9203,7 +9203,7 @@ List of active NixOS maintainers.
     email = "luiz@lferraz.com";
     github = "Fryuni";
     githubId = 11063910;
-    keys = [{fingerprint = "2109 4B0E 560B 031E F539  62C8 2B56 8731 DB24 47EC";}];
+    keys = [ { fingerprint = "2109 4B0E 560B 031E F539  62C8 2B56 8731 DB24 47EC"; } ];
   };
   fsagbuya = {
     email = "fa@m-labs.ph";
@@ -9265,14 +9265,14 @@ List of active NixOS maintainers.
     github = "fulsomenko";
     githubId = 14945057;
     name = "Max Emil Yoon Blomstervall";
-    keys = [{fingerprint = "D14A 78F2 AAC5 9A1B 3E1F  0547 044B 046E 5745 CC2B";}];
+    keys = [ { fingerprint = "D14A 78F2 AAC5 9A1B 3E1F  0547 044B 046E 5745 CC2B"; } ];
   };
   funkeleinhorn = {
     email = "git@funkeleinhorn.com";
     github = "funkeleinhorn";
     githubId = 103313934;
     name = "Funkeleinhorn";
-    keys = [{fingerprint = "689D 1C81 DA0D 1EB2 F029  D24E C7BE A25A 0A33 5A72";}];
+    keys = [ { fingerprint = "689D 1C81 DA0D 1EB2 F029  D24E C7BE A25A 0A33 5A72"; } ];
   };
   fusion809 = {
     email = "brentonhorne77@gmail.com";
@@ -9314,7 +9314,7 @@ List of active NixOS maintainers.
     github = "fx-chun";
     githubId = 40049608;
     name = "Faye Chun";
-    keys = [{fingerprint = "ACB8 DB1F E88D A908 6332  BDB1 5A71 B010 2FD7 3FC0";}];
+    keys = [ { fingerprint = "ACB8 DB1F E88D A908 6332  BDB1 5A71 B010 2FD7 3FC0"; } ];
   };
   fxfactorial = {
     email = "edgar.factorial@gmail.com";
@@ -9370,14 +9370,14 @@ List of active NixOS maintainers.
     github = "gabyx";
     githubId = 647437;
     name = "Gabriel Nützi";
-    keys = [{fingerprint = "90AE CCB9 7AD3 4CE4 3AED  9402 E969 172A B075 7EB8";}];
+    keys = [ { fingerprint = "90AE CCB9 7AD3 4CE4 3AED  9402 E969 172A B075 7EB8"; } ];
   };
   gador = {
     email = "florian.brandes@posteo.de";
     github = "gador";
     githubId = 1883533;
     name = "Florian Brandes";
-    keys = [{fingerprint = "0200 3EF8 8D2B CF2D 8F00  FFDC BBB3 E40E 5379 7FD9";}];
+    keys = [ { fingerprint = "0200 3EF8 8D2B CF2D 8F00  FFDC BBB3 E40E 5379 7FD9"; } ];
   };
   gaelj = {
     name = "Gaël James";
@@ -9414,7 +9414,7 @@ List of active NixOS maintainers.
     email = "git@galewebsite.com";
     github = "gale-username";
     githubId = 168143489;
-    keys = [{fingerprint = "1234 3726 9042 01F3 CE07  59BF A3B6 1E91 5508 F702";}];
+    keys = [ { fingerprint = "1234 3726 9042 01F3 CE07  59BF A3B6 1E91 5508 F702"; } ];
   };
   galen = {
     github = "galenhuntington";
@@ -9540,7 +9540,7 @@ List of active NixOS maintainers.
     email = "geno+dev@fireorbit.de";
     github = "genofire";
     githubId = 6905586;
-    keys = [{fingerprint = "386E D1BF 848A BB4A 6B4A  3C45 FC83 907C 125B C2BC";}];
+    keys = [ { fingerprint = "386E D1BF 848A BB4A 6B4A  3C45 FC83 907C 125B C2BC"; } ];
   };
   geoffreyfrogeye = {
     name = "Geoffrey Frogeye";
@@ -9548,14 +9548,14 @@ List of active NixOS maintainers.
     matrix = "@geoffrey:frogeye.fr";
     github = "GeoffreyFrogeye";
     githubId = 1685403;
-    keys = [{fingerprint = "4FBA 930D 314A 0321 5E2C  DB0A 8312 C8CA C1BA C289";}];
+    keys = [ { fingerprint = "4FBA 930D 314A 0321 5E2C  DB0A 8312 C8CA C1BA C289"; } ];
   };
   georgesalkhouri = {
     name = "Georges Alkhouri";
     email = "incense.stitch_0w@icloud.com";
     github = "GeorgesAlkhouri";
     githubId = 6077574;
-    keys = [{fingerprint = "1608 9E8D 7C59 54F2 6A7A 7BD0 8BD2 09DC C54F D339";}];
+    keys = [ { fingerprint = "1608 9E8D 7C59 54F2 6A7A 7BD0 8BD2 09DC C54F D339"; } ];
   };
   georgewhewell = {
     email = "georgerw@gmail.com";
@@ -9568,7 +9568,7 @@ List of active NixOS maintainers.
     github = "georgyo";
     githubId = 19374;
     name = "George Shammas";
-    keys = [{fingerprint = "D0CF 440A A703 E0F9 73CB  A078 82BB 70D5 41AE 2DB4";}];
+    keys = [ { fingerprint = "D0CF 440A A703 E0F9 73CB  A078 82BB 70D5 41AE 2DB4"; } ];
   };
   gepbird = {
     email = "gutyina.gergo.2@gmail.com";
@@ -9576,8 +9576,8 @@ List of active NixOS maintainers.
     githubId = 29818440;
     name = "Gutyina Gergő";
     keys = [
-      {fingerprint = "RoAfvqa6w1l8Vdm3W60TDXurYwJ6h03VEGD+wDNGEwc";}
-      {fingerprint = "MP2UpIRtJpbFFqyucP431H/FPCfn58UhEUTro4lXtRs";}
+      { fingerprint = "RoAfvqa6w1l8Vdm3W60TDXurYwJ6h03VEGD+wDNGEwc"; }
+      { fingerprint = "MP2UpIRtJpbFFqyucP431H/FPCfn58UhEUTro4lXtRs"; }
     ];
   };
   geraldog = {
@@ -9616,7 +9616,7 @@ List of active NixOS maintainers.
     githubId = 117491118;
     name = "Gabor Esperon";
     keys = [
-      {fingerprint = "8102 3AF7 84FC 4DA7 B9D7  ECFF A0AF 4AD2 D44C C6FE";}
+      { fingerprint = "8102 3AF7 84FC 4DA7 B9D7  ECFF A0AF 4AD2 D44C C6FE"; }
     ];
   };
   getchoo = {
@@ -9669,7 +9669,7 @@ List of active NixOS maintainers.
     github = "ghthor";
     githubId = 160298;
     name = "Will Owens";
-    keys = [{fingerprint = "8E98 BB01 BFF8 AEA4 E303  FC4C 8074 09C9 2CE2 3033";}];
+    keys = [ { fingerprint = "8E98 BB01 BFF8 AEA4 E303  FC4C 8074 09C9 2CE2 3033"; } ];
   };
   ghuntley = {
     email = "ghuntley@ghuntley.com";
@@ -9695,14 +9695,14 @@ List of active NixOS maintainers.
     githubId = 334958;
     matrix = "@giggio:matrix.org";
     name = "Giovanni Bassi";
-    keys = [{fingerprint = "275F 6749 AFD2 379D 1033  548C 1237 AB12 2E6F 4761";}];
+    keys = [ { fingerprint = "275F 6749 AFD2 379D 1033  548C 1237 AB12 2E6F 4761"; } ];
   };
   gigglesquid = {
     email = "jack.connors@protonmail.com";
     github = "GiggleSquid";
     githubId = 3685154;
     name = "Jack connors";
-    keys = [{fingerprint = "21DF 8034 B212 EDFF 9F19  9C19 F65B 7583 7ABF D019";}];
+    keys = [ { fingerprint = "21DF 8034 B212 EDFF 9F19  9C19 F65B 7583 7ABF D019"; } ];
   };
   gila = {
     email = "jeffry.molanus@gmail.com";
@@ -9814,7 +9814,7 @@ List of active NixOS maintainers.
     email = "root@gws.fyi";
     github = "glittershark";
     githubId = 1481027;
-    keys = [{fingerprint = "0F11 A989 879E 8BBB FDC1  E236 44EF 5B5E 861C 09A7";}];
+    keys = [ { fingerprint = "0F11 A989 879E 8BBB FDC1  E236 44EF 5B5E 861C 09A7"; } ];
   };
   gloaming = {
     email = "ch9871@gmail.com";
@@ -9857,7 +9857,7 @@ List of active NixOS maintainers.
     github = "Gobidev";
     githubId = 50576978;
     name = "Adrian Groh";
-    keys = [{fingerprint = "62BD BF30 83E9 7076 9665 B60B 3AA3 153E 98B0 D771";}];
+    keys = [ { fingerprint = "62BD BF30 83E9 7076 9665 B60B 3AA3 153E 98B0 D771"; } ];
   };
   goertzenator = {
     email = "daniel.goertzen@gmail.com";
@@ -9870,7 +9870,7 @@ List of active NixOS maintainers.
     github = "GoldsteinE";
     githubId = 12019211;
     name = "Maximilian Siling";
-    keys = [{fingerprint = "0BAF 2D87 CB43 746F 6237  2D78 DE60 31AB A0BB 269A";}];
+    keys = [ { fingerprint = "0BAF 2D87 CB43 746F 6237  2D78 DE60 31AB A0BB 269A"; } ];
   };
   Golo300 = {
     email = "lanzingertm@gmail.com";
@@ -9919,7 +9919,7 @@ List of active NixOS maintainers.
     email = "gauvain@govanify.com";
     github = "GovanifY";
     githubId = 6375438;
-    keys = [{fingerprint = "5214 2D39 A7CE F8FA 872B  CA7F DE62 E1E2 A614 5556";}];
+    keys = [ { fingerprint = "5214 2D39 A7CE F8FA 872B  CA7F DE62 E1E2 A614 5556"; } ];
   };
   govindsi = {
     email = "govind.sk85@gmail.com";
@@ -9932,14 +9932,14 @@ List of active NixOS maintainers.
     github = "gp2112";
     githubId = 26512375;
     name = "Guilherme Paixão";
-    keys = [{fingerprint = "4382 7E28 86E5 C34F 38D5  7753 8C81 4D62 5FBD 99D1";}];
+    keys = [ { fingerprint = "4382 7E28 86E5 C34F 38D5  7753 8C81 4D62 5FBD 99D1"; } ];
   };
   gpanders = {
     name = "Gregory Anders";
     email = "greg@gpanders.com";
     github = "gpanders";
     githubId = 8965202;
-    keys = [{fingerprint = "B9D5 0EDF E95E ECD0 C135  00A9 56E9 3C2F B6B0 8BDB";}];
+    keys = [ { fingerprint = "B9D5 0EDF E95E ECD0 C135  00A9 56E9 3C2F B6B0 8BDB"; } ];
   };
   gpl = {
     email = "nixos-6c64ce18-bbbc-414f-8dcb-f9b6b47fe2bc@isopleth.org";
@@ -10000,7 +10000,7 @@ List of active NixOS maintainers.
     github = "greaka";
     githubId = 2805834;
     name = "Greaka";
-    keys = [{fingerprint = "6275 FB5C C9AC 9D85 FF9E  44C5 EE92 A5CD C367 118C";}];
+    keys = [ { fingerprint = "6275 FB5C C9AC 9D85 FF9E  44C5 EE92 A5CD C367 118C"; } ];
   };
   greatnatedev = {
     email = "Nate@pelmel.net";
@@ -10032,7 +10032,7 @@ List of active NixOS maintainers.
     matrix = "@gregor:giesen.net";
     github = "grgi";
     githubId = 6435815;
-    keys = [{fingerprint = "0F92 602B 1860 4476 77F4  8A67 C303 16AA C10F 3EA7";}];
+    keys = [ { fingerprint = "0F92 602B 1860 4476 77F4  8A67 C303 16AA C10F 3EA7"; } ];
   };
   gridaphobe = {
     email = "eric@seidel.io";
@@ -10082,7 +10082,7 @@ List of active NixOS maintainers.
     email = "gabrielsantosdesouza@disroot.org";
     github = "gs-101";
     githubId = 172639817;
-    keys = [{fingerprint = "D1D3 37F6 CB32 02DC B9BA  337B F9D8 EABC F57E ED58";}];
+    keys = [ { fingerprint = "D1D3 37F6 CB32 02DC B9BA  337B F9D8 EABC F57E ED58"; } ];
     name = "Gabriel Santos";
   };
   gschwartz = {
@@ -10102,7 +10102,7 @@ List of active NixOS maintainers.
     github = "Guanran928";
     githubId = 68757440;
     name = "Guanran Wang";
-    keys = [{fingerprint = "7835 BC13 4560 0660 0448  5A2C 91F9 7D9E D126 39CF";}];
+    keys = [ { fingerprint = "7835 BC13 4560 0660 0448  5A2C 91F9 7D9E D126 39CF"; } ];
   };
   guekka = {
     github = "Guekka";
@@ -10183,7 +10183,7 @@ List of active NixOS maintainers.
     name = "guylamar2006";
     github = "guylamar2006";
     githubId = 4555064;
-    keys = [{fingerprint = "0438 6FD4 D588 E32B 206F 2B49 1C4F DEA2 DB34 FEE4";}];
+    keys = [ { fingerprint = "0438 6FD4 D588 E32B 206F 2B49 1C4F DEA2 DB34 FEE4"; } ];
   };
   guyonvarch = {
     github = "guyonvarch";
@@ -10227,7 +10227,7 @@ List of active NixOS maintainers.
     matrix = "@h7x4:nani.wtf";
     github = "h7x4";
     githubId = 14929991;
-    keys = [{fingerprint = "F7D3 7890 228A 9074 40E1  FD48 46B9 228E 814A 2AAC";}];
+    keys = [ { fingerprint = "F7D3 7890 228A 9074 40E1  FD48 46B9 228E 814A 2AAC"; } ];
   };
   hacker1024 = {
     name = "hacker1024";
@@ -10240,7 +10240,7 @@ List of active NixOS maintainers.
     email = "hadilq.dev@gmail.com";
     github = "hadilq";
     githubId = 5190539;
-    keys = [{fingerprint = "AD3D 53CB A68A FEC0 8065  BCBB 416A D9E8 E372 C075";}];
+    keys = [ { fingerprint = "AD3D 53CB A68A FEC0 8065  BCBB 416A D9E8 E372 C075"; } ];
   };
   hadziqM = {
     name = "Hadziq Masfuh";
@@ -10332,7 +10332,7 @@ List of active NixOS maintainers.
     github = "HaoZeke";
     githubId = 4336207;
     name = "Rohit Goswami";
-    keys = [{fingerprint = "74B1 F67D 8E43 A94A 7554  0768 9CCC E364 02CB 49A6";}];
+    keys = [ { fingerprint = "74B1 F67D 8E43 A94A 7554  0768 9CCC E364 02CB 49A6"; } ];
   };
   happy-river = {
     email = "happyriver93@runbox.com";
@@ -10365,7 +10365,7 @@ List of active NixOS maintainers.
     github = "hardselius";
     githubId = 1422583;
     name = "Martin Hardselius";
-    keys = [{fingerprint = "3F35 E4CA CBF4 2DE1 2E90  53E5 03A6 E6F7 8693 6619";}];
+    keys = [ { fingerprint = "3F35 E4CA CBF4 2DE1 2E90  53E5 03A6 E6F7 8693 6619"; } ];
   };
   HarisDotParis = {
     name = "Haris";
@@ -10397,7 +10397,7 @@ List of active NixOS maintainers.
     email = "haskellisierer@proton.me";
     github = "HaskellHegemonie";
     githubId = 73712423;
-    keys = [{fingerprint = "A559 0A2A 5B06 1923 3917  5F13 5622 C205 6513 577B";}];
+    keys = [ { fingerprint = "A559 0A2A 5B06 1923 3917  5F13 5622 C205 6513 577B"; } ];
   };
   haslersn = {
     email = "haslersn@fius.informatik.uni-stuttgart.de";
@@ -10417,7 +10417,7 @@ List of active NixOS maintainers.
     email = "hauskens-git@disp.lease>";
     github = "hauskens";
     githubId = 79340822;
-    keys = [{fingerprint = "3582 5B85 66C8 4F36 45C7  EC42 809F 7938 9CB1 8650";}];
+    keys = [ { fingerprint = "3582 5B85 66C8 4F36 45C7  EC42 809F 7938 9CB1 8650"; } ];
   };
   hawkw = {
     email = "eliza@elizas.website";
@@ -10461,7 +10461,7 @@ List of active NixOS maintainers.
     email = "hdhog@hdhog.ru";
     github = "hdhog";
     githubId = 386666;
-    keys = [{fingerprint = "A25F 6321 AAB4 4151 4085  9924 952E ACB7 6703 BA63";}];
+    keys = [ { fingerprint = "A25F 6321 AAB4 4151 4085  9924 952E ACB7 6703 BA63"; } ];
   };
   hectorj = {
     email = "hector.jusforgues+nixos@gmail.com";
@@ -10490,7 +10490,7 @@ List of active NixOS maintainers.
   heichro = {
     github = "heichro";
     githubId = 76887148;
-    keys = [{fingerprint = "BBA7 9E8E 17FE 9C3F BFEA  61E8 30D0 186F 4E19 7E48";}];
+    keys = [ { fingerprint = "BBA7 9E8E 17FE 9C3F BFEA  61E8 30D0 186F 4E19 7E48"; } ];
     name = "heichro";
   };
   heijligen = {
@@ -10657,14 +10657,14 @@ List of active NixOS maintainers.
     matrix = "@hey2022:matrix.org";
     github = "hey2022";
     githubId = 48553457;
-    keys = [{fingerprint = "128E 09C0 6F73 D678 6BB5  E551 5EA5 3C75 F7BE 3EDE";}];
+    keys = [ { fingerprint = "128E 09C0 6F73 D678 6BB5  E551 5EA5 3C75 F7BE 3EDE"; } ];
   };
   heyimnova = {
     email = "git@heyimnova.dev";
     github = "heyimnova";
     githubId = 115728866;
     name = "Nova Witterick";
-    keys = [{fingerprint = "4304 6B43 8D83 078E 3DF7  10D6 DEB0 E15C 6D2A 5A7C";}];
+    keys = [ { fingerprint = "4304 6B43 8D83 078E 3DF7  10D6 DEB0 E15C 6D2A 5A7C"; } ];
   };
   heywoodlh = {
     email = "nixpkgs@heywoodlh.io";
@@ -10717,7 +10717,7 @@ List of active NixOS maintainers.
     github = "vale981";
     githubId = 4025991;
     name = "Valentin Boettcher";
-    keys = [{fingerprint = "45A9 9917 578C D629 9F5F  B5B4 C22D 4DE4 D7B3 2D19";}];
+    keys = [ { fingerprint = "45A9 9917 578C D629 9F5F  B5B4 C22D 4DE4 D7B3 2D19"; } ];
   };
   hitsmaxft = {
     name = "Bhe Hongtyu";
@@ -10730,7 +10730,7 @@ List of active NixOS maintainers.
     name = "Henrik Jonsson";
     github = "hkjn";
     githubId = 287215;
-    keys = [{fingerprint = "D618 7A03 A40A 3D56 62F5  4B46 03EF BF83 9A5F DC15";}];
+    keys = [ { fingerprint = "D618 7A03 A40A 3D56 62F5  4B46 03EF BF83 9A5F DC15"; } ];
   };
   hlad = {
     email = "hlad+nix@hlad.org";
@@ -10762,7 +10762,7 @@ List of active NixOS maintainers.
     email = "hello@haseebmajid.dev";
     github = "hmajid2301";
     githubId = 998807;
-    keys = [{fingerprint = "A236 785D 59F1 9076 1E9C E8EC 7828 3DB3 D233 E1F9";}];
+    keys = [ { fingerprint = "A236 785D 59F1 9076 1E9C E8EC 7828 3DB3 D233 E1F9"; } ];
   };
   hmenke = {
     name = "Henri Menke";
@@ -10770,7 +10770,7 @@ List of active NixOS maintainers.
     matrix = "@hmenke:matrix.org";
     github = "hmenke";
     githubId = 1903556;
-    keys = [{fingerprint = "F1C5 760E 45B9 9A44 72E9  6BFB D65C 9AFB 4C22 4DA3";}];
+    keys = [ { fingerprint = "F1C5 760E 45B9 9A44 72E9  6BFB D65C 9AFB 4C22 4DA3"; } ];
   };
   hogcycle = {
     email = "nate@gysli.ng";
@@ -10814,7 +10814,7 @@ List of active NixOS maintainers.
     matrix = "@honnip:matrix.org";
     github = "honnip";
     githubId = 108175486;
-    keys = [{fingerprint = "E4DD 51F7 FA3F DCF1 BAF6  A72C 576E 43EF 8482 E415";}];
+    keys = [ { fingerprint = "E4DD 51F7 FA3F DCF1 BAF6  A72C 576E 43EF 8482 E415"; } ];
   };
   hoppla20 = {
     email = "privat@vincentcui.de";
@@ -10834,7 +10834,7 @@ List of active NixOS maintainers.
     matrix = "@hougo:liiib.re";
     github = "hrenard";
     githubId = 7594435;
-    keys = [{fingerprint = "3AE9 67F9 2C9F 55E9 03C8  283F 3A28 5FD4 7020 9C59";}];
+    keys = [ { fingerprint = "3AE9 67F9 2C9F 55E9 03C8  283F 3A28 5FD4 7020 9C59"; } ];
   };
   hoverbear = {
     email = "operator+nix@hoverbear.org";
@@ -10903,7 +10903,7 @@ List of active NixOS maintainers.
     matrix = "@huantian:huantian.dev";
     github = "huantianad";
     githubId = 20760920;
-    keys = [{fingerprint = "731A 7A05 AD8B 3AE5 956A  C227 4A03 18E0 4E55 5DE5";}];
+    keys = [ { fingerprint = "731A 7A05 AD8B 3AE5 956A  C227 4A03 18E0 4E55 5DE5"; } ];
   };
   hubble = {
     name = "Hubble the Wolverine";
@@ -10953,7 +10953,7 @@ List of active NixOS maintainers.
     github = "HugoReeves";
     githubId = 20039091;
     name = "Hugo Reeves";
-    keys = [{fingerprint = "78C2 E81C 828A 420B 269A  EBC1 49FA 39F8 A7F7 35F9";}];
+    keys = [ { fingerprint = "78C2 E81C 828A 420B 269A  EBC1 49FA 39F8 A7F7 35F9"; } ];
   };
   hulr = {
     github = "hulr";
@@ -10989,7 +10989,7 @@ List of active NixOS maintainers.
     github = "huskyistaken";
     githubId = 20684258;
     name = "Luna Perego";
-    keys = [{fingerprint = "09E4 B981 9B93 5B0C 0B91  1274 0578 7332 9217 08FF";}];
+    keys = [ { fingerprint = "09E4 B981 9B93 5B0C 0B91  1274 0578 7332 9217 08FF"; } ];
   };
   hustlerone = {
     email = "nine-ball@tutanota.com";
@@ -11003,7 +11003,7 @@ List of active NixOS maintainers.
     github = "Huy-Ngo";
     name = "Ngô Ngọc Đức Huy";
     githubId = 19296926;
-    keys = [{fingerprint = "DF12 23B1 A9FD C5BE 3DA5  B6F7 904A F1C7 CDF6 95C3";}];
+    keys = [ { fingerprint = "DF12 23B1 A9FD C5BE 3DA5  B6F7 904A F1C7 CDF6 95C3"; } ];
   };
   hxtmdev = {
     email = "daniel@hxtm.dev";
@@ -11022,7 +11022,7 @@ List of active NixOS maintainers.
     email = "bryan@hyshka.com";
     github = "hyshka";
     githubId = 2090758;
-    keys = [{fingerprint = "24F4 1925 28C4 8797 E539  F247 DB2D 93D1 BFAA A6EA";}];
+    keys = [ { fingerprint = "24F4 1925 28C4 8797 E539  F247 DB2D 93D1 BFAA A6EA"; } ];
   };
   hythera = {
     name = "Hythera";
@@ -11063,14 +11063,14 @@ List of active NixOS maintainers.
     github = "iagocq";
     githubId = 18238046;
     name = "Iago Manoel Brito";
-    keys = [{fingerprint = "DF90 9D58 BEE4 E73A 1B8C  5AF3 35D3 9F9A 9A1B C8DA";}];
+    keys = [ { fingerprint = "DF90 9D58 BEE4 E73A 1B8C  5AF3 35D3 9F9A 9A1B C8DA"; } ];
   };
   iamanaws = {
     email = "iamanaws@httpd.dev";
     github = "iamanaws";
     githubId = 78835633;
     name = "Angel J";
-    keys = [{fingerprint = "CF10 DCBB 9318 BE1D 6040  4222 272C 61AB 190D ED28";}];
+    keys = [ { fingerprint = "CF10 DCBB 9318 BE1D 6040  4222 272C 61AB 190D ED28"; } ];
   };
   iammrinal0 = {
     email = "nixpkgs@mrinalpurohit.in";
@@ -11102,7 +11102,7 @@ List of active NixOS maintainers.
     github = "ibizaman";
     githubId = 1044950;
     name = "Pierre Penninckx";
-    keys = [{fingerprint = "A01F 10C6 7176 B2AE 2A34  1A56 D4C5 C37E 6031 A3FE";}];
+    keys = [ { fingerprint = "A01F 10C6 7176 B2AE 2A34  1A56 D4C5 C37E 6031 A3FE"; } ];
   };
   iblech = {
     email = "iblech@speicherleck.de";
@@ -11227,7 +11227,7 @@ List of active NixOS maintainers.
     github = "ilai-deutel";
     githubId = 10098207;
     name = "Ilaï Deutel";
-    keys = [{fingerprint = "1025 8841 8FF7 E165 6964  90A2 06E8 A973 4948 08A2";}];
+    keys = [ { fingerprint = "1025 8841 8FF7 E165 6964  90A2 06E8 A973 4948 08A2"; } ];
   };
   ilarvne = {
     email = "ilarvne@proton.me";
@@ -11370,7 +11370,7 @@ List of active NixOS maintainers.
     github = "impl";
     githubId = 41129;
     name = "Noah Fontes";
-    keys = [{fingerprint = "F5B2 BE1B 9AAD 98FE 2916  5597 3665 FFF7 9D38 7BAA";}];
+    keys = [ { fingerprint = "F5B2 BE1B 9AAD 98FE 2916  5597 3665 FFF7 9D38 7BAA"; } ];
   };
   imrying = {
     email = "philiprying@gmail.com";
@@ -11383,7 +11383,7 @@ List of active NixOS maintainers.
     github = "ImSapphire";
     githubId = 48931512;
     name = "Sapphire";
-    keys = [{fingerprint = "D303 4473 1843 D27B 5D4E  2273 6429 11AA 4025 C8CC";}];
+    keys = [ { fingerprint = "D303 4473 1843 D27B 5D4E  2273 6429 11AA 4025 C8CC"; } ];
   };
   imsick = {
     email = "lent-lather-excuse@duck.com";
@@ -11457,21 +11457,21 @@ List of active NixOS maintainers.
     github = "infinisil";
     githubId = 20525370;
     name = "Silvan Mosberger";
-    keys = [{fingerprint = "6C2B 55D4 4E04 8266 6B7D  DA1A 422E 9EDA E015 7170";}];
+    keys = [ { fingerprint = "6C2B 55D4 4E04 8266 6B7D  DA1A 422E 9EDA E015 7170"; } ];
   };
   insipx = {
     email = "github@andrewplaza.dev";
     github = "insipx";
     githubId = 6452260;
     name = "Andrew Plaza";
-    keys = [{fingerprint = "843D 72A9 EB79 A869 2C58  5B3A E773 8A7A 0F5C DB89";}];
+    keys = [ { fingerprint = "843D 72A9 EB79 A869 2C58  5B3A E773 8A7A 0F5C DB89"; } ];
   };
   Intuinewin = {
     email = "antoinelabarussias@gmail.com";
     github = "Intuinewin";
     githubId = 13691729;
     name = "Antoine Labarussias";
-    keys = [{fingerprint = "5CB5 9AA0 D180 1997 2FB3  E0EC 943A 1DE9 372E BE4E";}];
+    keys = [ { fingerprint = "5CB5 9AA0 D180 1997 2FB3  E0EC 943A 1DE9 372E BE4E"; } ];
   };
   io12 = {
     github = "io12";
@@ -11519,7 +11519,7 @@ List of active NixOS maintainers.
     matrix = "@irenes:matrix.org";
     github = "IreneKnapp";
     githubId = 157678;
-    keys = [{fingerprint = "E864 BDFA AB55 36FD C905  5195 DBF2 52AF FB26 19FD";}];
+    keys = [ { fingerprint = "E864 BDFA AB55 36FD C905  5195 DBF2 52AF FB26 19FD"; } ];
   };
   ironicbadger = {
     email = "alexktz@gmail.com";
@@ -11551,7 +11551,7 @@ List of active NixOS maintainers.
     email = "isgy@teiyg.com";
     github = "tgys";
     githubId = 13622947;
-    keys = [{fingerprint = "1412 816B A9FA F62F D051 1975 D3E1 B013 B463 1293";}];
+    keys = [ { fingerprint = "1412 816B A9FA F62F D051 1975 D3E1 B013 B463 1293"; } ];
   };
   isomorph70 = {
     name = "Svend Haugaard Sørensen";
@@ -11581,14 +11581,14 @@ List of active NixOS maintainers.
     github = "itepastra";
     githubId = 27058689;
     email = "itepastra@gmail.com";
-    keys = [{fingerprint = "E681 4CAF 06AE B076 D55D  3E32 A16C DCBF 1472 541F";}];
+    keys = [ { fingerprint = "E681 4CAF 06AE B076 D55D  3E32 A16C DCBF 1472 541F"; } ];
   };
   itsvic-dev = {
     email = "contact@itsvic.dev";
     name = "Victor B.";
     github = "itsvic-dev";
     githubId = 17727163;
-    keys = [{fingerprint = "FBAA B86A 101B 4C5F D4F1  25D2 E93D DAC1 7E5D 6CA1";}];
+    keys = [ { fingerprint = "FBAA B86A 101B 4C5F D4F1  25D2 E93D DAC1 7E5D 6CA1"; } ];
   };
   ius = {
     email = "j.de.gram@gmail.com";
@@ -11601,7 +11601,7 @@ List of active NixOS maintainers.
     name = "iv-nn";
     github = "iv-nn";
     githubId = 49885246;
-    keys = [{fingerprint = "6358 EF87 86E0 EF2F 1628  103F BAB5 F165 1C71 C9C3";}];
+    keys = [ { fingerprint = "6358 EF87 86E0 EF2F 1628  103F BAB5 F165 1C71 C9C3"; } ];
   };
   ivalery111 = {
     name = "Valery";
@@ -11638,13 +11638,13 @@ List of active NixOS maintainers.
     github = "ivanbrennan";
     githubId = 1672874;
     name = "Ivan Brennan";
-    keys = [{fingerprint = "7311 2700 AB4F 4CDF C68C  F6A5 79C3 C47D C652 EA54";}];
+    keys = [ { fingerprint = "7311 2700 AB4F 4CDF C68C  F6A5 79C3 C47D C652 EA54"; } ];
   };
   ivankovnatsky = {
     github = "ivankovnatsky";
     githubId = 75213;
     name = "Ivan Kovnatsky";
-    keys = [{fingerprint = "6BD3 7248 30BD 941E 9180  C1A3 3A33 FA4C 82ED 674F";}];
+    keys = [ { fingerprint = "6BD3 7248 30BD 941E 9180  C1A3 3A33 FA4C 82ED 674F"; } ];
   };
   ivanmoreau = {
     email = "Iván Molina Rebolledo";
@@ -11675,7 +11675,7 @@ List of active NixOS maintainers.
     github = "ixhbinphoenix";
     githubId = 47122082;
     name = "Emilia Nyx";
-    keys = [{fingerprint = "91DB 328E 3FAB 8A08 9AF6  5276 3E62 370C 1D77 3013";}];
+    keys = [ { fingerprint = "91DB 328E 3FAB 8A08 9AF6  5276 3E62 370C 1D77 3013"; } ];
   };
   ixmatus = {
     email = "parnell@digitalmentat.com";
@@ -11760,14 +11760,14 @@ List of active NixOS maintainers.
     email = "contact@ja1den.me";
     github = "ja1den";
     githubId = 49811314;
-    keys = [{fingerprint = "CC36 4CF4 32DD 443F 27FC  033C 3475 AA20 D72F 6A93";}];
+    keys = [ { fingerprint = "CC36 4CF4 32DD 443F 27FC  033C 3475 AA20 D72F 6A93"; } ];
   };
   jaanonim = {
     name = "Jaanonim";
     email = "mat8mro@gmail.com";
     github = "jaanonim";
     githubId = 28810058;
-    keys = [{fingerprint = "5C4A 273F 5F11 3DF7 ECDF  0AD7 933A F32D 3ABD 5CAF";}];
+    keys = [ { fingerprint = "5C4A 273F 5F11 3DF7 ECDF  0AD7 933A F32D 3ABD 5CAF"; } ];
   };
   jab = {
     name = "Joshua Bronson";
@@ -11822,14 +11822,14 @@ List of active NixOS maintainers.
     email = "jacobkoziej@gmail.com";
     github = "jacobkoziej";
     githubId = 45084216;
-    keys = [{fingerprint = "1BF9 8D10 E0D0 0B41 5723  5836 4C13 3A84 E646 9228";}];
+    keys = [ { fingerprint = "1BF9 8D10 E0D0 0B41 5723  5836 4C13 3A84 E646 9228"; } ];
   };
   JacoMalan1 = {
     name = "Jaco Malan";
     email = "jacom@codelog.co.za";
     github = "JacoMalan1";
     githubId = 10290409;
-    keys = [{fingerprint = "339C 9213 7F2D 5D6E 2B6A  6E98 240B B4C4 27BC 327A";}];
+    keys = [ { fingerprint = "339C 9213 7F2D 5D6E 2B6A  6E98 240B B4C4 27BC 327A"; } ];
   };
   jaculabilis = {
     name = "Tim Van Baak";
@@ -11848,7 +11848,7 @@ List of active NixOS maintainers.
     github = "jakecleary";
     githubId = 4572429;
     name = "Jake Cleary";
-    keys = [{fingerprint = "6192 E5CC 28B8 FA7E F5F3  775F 3726 5B1E 496C 92A2";}];
+    keys = [ { fingerprint = "6192 E5CC 28B8 FA7E F5F3  775F 3726 5B1E 496C 92A2"; } ];
   };
   jakedevs = {
     email = "work@jakedevs.net";
@@ -11862,7 +11862,7 @@ List of active NixOS maintainers.
     matrix = "@jakehamilton:matrix.org";
     github = "jakehamilton";
     githubId = 7005773;
-    keys = [{fingerprint = "B982 0250 1720 D540 6A18  2DA8 188E 4945 E85B 2D21";}];
+    keys = [ { fingerprint = "B982 0250 1720 D540 6A18  2DA8 188E 4945 E85B 2D21"; } ];
   };
   jakeisnt = {
     name = "Jacob Chvatal";
@@ -11911,7 +11911,7 @@ List of active NixOS maintainers.
     name = "jamalam";
     github = "Jamalam360";
     githubId = 56727311;
-    keys = [{fingerprint = "B1B2 2BA0 FC39 D4B4 2240  5F55 D86C D68E 8DB2 E368";}];
+    keys = [ { fingerprint = "B1B2 2BA0 FC39 D4B4 2240  5F55 D86C D68E 8DB2 E368"; } ];
   };
   jamerrq = {
     name = "Jamer José";
@@ -11935,7 +11935,7 @@ List of active NixOS maintainers.
     name = "James Ward";
     github = "jamesward";
     githubId = 65043;
-    keys = [{fingerprint = "82F9 4BBD F95C 247B BD21  396B 9A0B 94DE C0FF A7EE";}];
+    keys = [ { fingerprint = "82F9 4BBD F95C 247B BD21  396B 9A0B 94DE C0FF A7EE"; } ];
   };
   jamiemagee = {
     email = "jamie.magee@gmail.com";
@@ -12154,14 +12154,14 @@ List of active NixOS maintainers.
     githubId = 740022;
     matrix = "@jeff:ocjtech.us";
     name = "Jeffrey C. Ollie";
-    keys = [{fingerprint = "A8CF 5B72 ABC3 9A17 3FEA  620E 6F86 035A 6D97 044E";}];
+    keys = [ { fingerprint = "A8CF 5B72 ABC3 9A17 3FEA  620E 6F86 035A 6D97 044E"; } ];
   };
   jcouyang = {
     email = "oyanglulu@gmail.com";
     github = "jcouyang";
     githubId = 1235045;
     name = "Jichao Ouyang";
-    keys = [{fingerprint = "A506 C38D 5CC8 47D0 DF01  134A DA8B 833B 5260 4E63";}];
+    keys = [ { fingerprint = "A506 C38D 5CC8 47D0 DF01  134A DA8B 833B 5260 4E63"; } ];
   };
   jcs090218 = {
     email = "jcs090218@gmail.com";
@@ -12197,7 +12197,7 @@ List of active NixOS maintainers.
     email = "jdanek@redhat.com";
     github = "jirkadanek";
     githubId = 17877663;
-    keys = [{fingerprint = "D4A6 F051 AD58 2E7C BCED  5439 6927 5CAD F15D 872E";}];
+    keys = [ { fingerprint = "D4A6 F051 AD58 2E7C BCED  5439 6927 5CAD F15D 872E"; } ];
     name = "Jiri Daněk";
   };
   jdbaldry = {
@@ -12281,7 +12281,7 @@ List of active NixOS maintainers.
     github = "jefferyoo";
     githubId = 237098253;
     name = "Jeffery Oo";
-    keys = [{fingerprint = "7129 408E 3D97 47EB FCE1  A6D5 1999 2BEC E706 CC59";}];
+    keys = [ { fingerprint = "7129 408E 3D97 47EB FCE1  A6D5 1999 2BEC E706 CC59"; } ];
   };
   jefflabonte = {
     email = "jean-francois.labonte@brightonlabs.ai";
@@ -12338,7 +12338,7 @@ List of active NixOS maintainers.
     github = "jervw";
     githubId = 53620688;
     name = "Jere Vuola";
-    keys = [{fingerprint = "56C2 5B5B 2075 6352 B4B0  E17E F188 3717 47DA 5895";}];
+    keys = [ { fingerprint = "56C2 5B5B 2075 6352 B4B0  E17E F188 3717 47DA 5895"; } ];
   };
   jeschli = {
     email = "jeschli@gmail.com";
@@ -12392,7 +12392,7 @@ List of active NixOS maintainers.
     github = "jezcope";
     githubId = 457628;
     name = "Jez Cope";
-    keys = [{fingerprint = "D9DA 3E47 E8BD 377D A317  B3D0 9E42 CE07 1C45 59D1";}];
+    keys = [ { fingerprint = "D9DA 3E47 E8BD 377D A317  B3D0 9E42 CE07 1C45 59D1"; } ];
   };
   jf-uu = {
     github = "jf-uu";
@@ -12404,7 +12404,7 @@ List of active NixOS maintainers.
     github = "jfchevrette";
     githubId = 3001;
     name = "Jean-Francois Chevrette";
-    keys = [{fingerprint = "B612 96A9 498E EECD D5E9  C0F0 67A0 5858 0129 0DC6";}];
+    keys = [ { fingerprint = "B612 96A9 498E EECD D5E9  C0F0 67A0 5858 0129 0DC6"; } ];
   };
   jflanglois = {
     email = "yourstruly@julienlanglois.me";
@@ -12417,7 +12417,7 @@ List of active NixOS maintainers.
     email = "jeremyfleischman@gmail.com";
     github = "jfly";
     githubId = 277474;
-    keys = [{fingerprint = "F1F1 3395 8E8E 9CC4 D9FC  9647 1931 9CD8 416A 642B";}];
+    keys = [ { fingerprint = "F1F1 3395 8E8E 9CC4 D9FC  9647 1931 9CD8 416A 642B"; } ];
   };
   jfroche = {
     name = "Jean-François Roche";
@@ -12425,7 +12425,7 @@ List of active NixOS maintainers.
     matrix = "@jfroche:matrix.pyxel.cloud";
     github = "jfroche";
     githubId = 207369;
-    keys = [{fingerprint = "7EB1 C02A B62B B464 6D7C  E4AE D1D0 9DE1 69EA 19A0";}];
+    keys = [ { fingerprint = "7EB1 C02A B62B B464 6D7C  E4AE D1D0 9DE1 69EA 19A0"; } ];
   };
   jfvillablanca = {
     email = "jmfv.dev@gmail.com";
@@ -12499,7 +12499,7 @@ List of active NixOS maintainers.
     email = "joel@airwebreathe.org.uk";
     github = "jhol";
     githubId = 1449493;
-    keys = [{fingerprint = "08F7 2546 95DE EAEF 03DE  B0E4 D874 562D DC99 D889";}];
+    keys = [ { fingerprint = "08F7 2546 95DE EAEF 03DE  B0E4 D874 562D DC99 D889"; } ];
   };
   jhollowe = {
     email = "jhollowe@johnhollowell.com";
@@ -12512,7 +12512,7 @@ List of active NixOS maintainers.
     github = "jhult";
     githubId = 9849069;
     name = "Jonathan Hult";
-    keys = [{fingerprint = "DEE7 054C 5D43 ABEA C0F9  8BE4 3512 C8F8 2E2F 2A16";}];
+    keys = [ { fingerprint = "DEE7 054C 5D43 ABEA C0F9  8BE4 3512 C8F8 2E2F 2A16"; } ];
   };
   jiegec = {
     name = "Jiajie Chen";
@@ -12608,7 +12608,7 @@ List of active NixOS maintainers.
     github = "jlamur";
     githubId = 7054317;
     name = "Jules Lamur";
-    keys = [{fingerprint = "B768 6CD7 451A 650D 9C54  4204 6710 CF0C 1CBD 7762";}];
+    keys = [ { fingerprint = "B768 6CD7 451A 650D 9C54  4204 6710 CF0C 1CBD 7762"; } ];
   };
   jlbribeiro = {
     email = "nix@jlbribeiro.com";
@@ -12683,9 +12683,9 @@ List of active NixOS maintainers.
     name = "João Figueira";
     keys = [
       # GitHub signing key
-      {fingerprint = "EC08 7AA3 DEAD A972 F015  6371 DC7A E56A E98E 02D7";}
+      { fingerprint = "EC08 7AA3 DEAD A972 F015  6371 DC7A E56A E98E 02D7"; }
       # Email encryption
-      {fingerprint = "816D 23F5 E672 EC58 7674  4A73 197F 9A63 2D13 9E30";}
+      { fingerprint = "816D 23F5 E672 EC58 7674  4A73 197F 9A63 2D13 9E30"; }
     ];
   };
   jmendyk = {
@@ -12759,14 +12759,14 @@ List of active NixOS maintainers.
     github = "joaoymoreira";
     githubId = 151087767;
     name = "João Moreira";
-    keys = [{fingerprint = "F457 0A3A 5F89 22F8 F572  E075 EF8B F2C8 C5F4 097D";}];
+    keys = [ { fingerprint = "F457 0A3A 5F89 22F8 F572  E075 EF8B F2C8 C5F4 097D"; } ];
   };
   joaquintrinanes = {
     email = "hi@joaquint.io";
     github = "JoaquinTrinanes";
     name = "Joaquín Triñanes";
     githubId = 1385934;
-    keys = [{fingerprint = "3A13 5C15 E1D5 850D 2F90  AB25 6E14 46DD 451C 6BAF";}];
+    keys = [ { fingerprint = "3A13 5C15 E1D5 850D 2F90  AB25 6E14 46DD 451C 6BAF"; } ];
   };
   joblade = {
     email = "bladeur13@free.fr";
@@ -12923,7 +12923,7 @@ List of active NixOS maintainers.
     github = "joinemm";
     githubId = 26210439;
     name = "Joonas Rautiola";
-    keys = [{fingerprint = "87EC DD30 6614 E510 5299  F0D4 090E B48A 4669 AA54";}];
+    keys = [ { fingerprint = "87EC DD30 6614 E510 5299  F0D4 090E B48A 4669 AA54"; } ];
   };
   Jojo4GH = {
     name = "Jonas Broeckmann";
@@ -12936,7 +12936,7 @@ List of active NixOS maintainers.
     matrix = "@jojosch:jswc.de";
     github = "jojosch";
     githubId = 327488;
-    keys = [{fingerprint = "7249 70E6 A661 D84E 8B47  678A 0590 93B1 A278 BCD0";}];
+    keys = [ { fingerprint = "7249 70E6 A661 D84E 8B47  678A 0590 93B1 A278 BCD0"; } ];
   };
   jokatzke = {
     email = "jokatzke@fastmail.com";
@@ -12962,7 +12962,7 @@ List of active NixOS maintainers.
     github = "jolars";
     githubId = 13087841;
     name = "Johan Larsson";
-    keys = [{fingerprint = "F0D6 BDE7 C7D1 6B3F 7883  73E7 2A41 C0FE DD6F F540";}];
+    keys = [ { fingerprint = "F0D6 BDE7 C7D1 6B3F 7883  73E7 2A41 C0FE DD6F F540"; } ];
   };
   jolheiser = {
     email = "nixpkgs@jolheiser.com";
@@ -12982,7 +12982,7 @@ List of active NixOS maintainers.
     matrix = "@jona:matrix.jonaenz.de";
     github = "JonaEnz";
     githubId = 57130301;
-    keys = [{fingerprint = "1CC5 B67C EB9A 13A5 EDF6 F10E 0B4A 3662 FC58 9202";}];
+    keys = [ { fingerprint = "1CC5 B67C EB9A 13A5 EDF6 F10E 0B4A 3662 FC58 9202"; } ];
   };
   jonas-w = {
     email = "nixpkgs@03j.de";
@@ -13058,7 +13058,7 @@ List of active NixOS maintainers.
     email = "jordan@bravo.cc";
     github = "jordan-bravo";
     githubId = 62706808;
-    keys = [{fingerprint = "9C7B 45CD CF53 B483 9BB8  000E C6E3 AECE B5E1 0B1E";}];
+    keys = [ { fingerprint = "9C7B 45CD CF53 B483 9BB8  000E C6E3 AECE B5E1 0B1E"; } ];
   };
   jordanisaacs = {
     name = "Jordan Isaacs";
@@ -13261,7 +13261,7 @@ List of active NixOS maintainers.
     matrix = "@6pak:matrix.org";
     github = "js6pak";
     githubId = 35262707;
-    keys = [{fingerprint = "66D1 1EA6 571D E4F9 16B3  B8EB 3E3C D91E B1AA FB06";}];
+    keys = [ { fingerprint = "66D1 1EA6 571D E4F9 16B3  B8EB 3E3C D91E B1AA FB06"; } ];
   };
   jshcmpbll = {
     email = "me@joshuadcampbell.com";
@@ -13310,7 +13310,7 @@ List of active NixOS maintainers.
     name = "Julien Coolen";
     github = "jtcoolen";
     githubId = 54635632;
-    keys = [{fingerprint = "4C68 56EE DFDA 20FB 77E8  9169 1964 2151 C218 F6F5";}];
+    keys = [ { fingerprint = "4C68 56EE DFDA 20FB 77E8  9169 1964 2151 C218 F6F5"; } ];
   };
   jthulhu = {
     name = "Adrien Mathieu";
@@ -13355,7 +13355,7 @@ List of active NixOS maintainers.
     github = "jcmuller";
     matrix = "@jcmuller@beeper.com";
     name = "Juan C. Müller";
-    keys = [{fingerprint = "D78D 25D8 A1B8 2596 267F  35B8 F44E A51A 28F9 B4A7";}];
+    keys = [ { fingerprint = "D78D 25D8 A1B8 2596 267F  35B8 F44E A51A 28F9 B4A7"; } ];
   };
   juaningan = {
     email = "juaningan@gmail.com";
@@ -13394,7 +13394,7 @@ List of active NixOS maintainers.
     matrix = "@julian:matrix.epiccraft-mc.de";
     github = "juli0604";
     githubId = 62934740;
-    keys = [{fingerprint = "E9C6 44C7 F6AA A865 4CB9  2723 22C8 B0CE B9AC 4AFF";}];
+    keys = [ { fingerprint = "E9C6 44C7 F6AA A865 4CB9  2723 22C8 B0CE B9AC 4AFF"; } ];
   };
   juliabru = {
     name = "Julia Brunenberg";
@@ -13417,7 +13417,7 @@ List of active NixOS maintainers.
     name = "Julian Partanen";
     github = "JulianFP";
     githubId = 70963316;
-    keys = [{fingerprint = "C61D 7747 43DE EF05 4E4A  3AC1 6FE2 79EB 5C9F 3466";}];
+    keys = [ { fingerprint = "C61D 7747 43DE EF05 4E4A  3AC1 6FE2 79EB 5C9F 3466"; } ];
   };
   juliendehos = {
     email = "dehos@lisic.univ-littoral.fr";
@@ -13448,7 +13448,7 @@ List of active NixOS maintainers.
     github = "ju1m";
     githubId = 21160136;
     name = "Julien Moutinho";
-    keys = [{fingerprint = "4FE4 6703 4C11 017B 429B  AC53 A58C D81C 3863 926F";}];
+    keys = [ { fingerprint = "4FE4 6703 4C11 017B 429B  AC53 A58C D81C 3863 926F"; } ];
   };
   Julow = {
     email = "jules@j3s.fr";
@@ -13468,7 +13468,7 @@ List of active NixOS maintainers.
     github = "junestepp";
     githubId = 26205306;
     name = "June Stepp";
-    keys = [{fingerprint = "2561 0243 2233 CFE6 E13E  3C33 348C 6EB3 39AE C582";}];
+    keys = [ { fingerprint = "2561 0243 2233 CFE6 E13E  3C33 348C 6EB3 39AE C582"; } ];
   };
   junjihashimoto = {
     email = "junji.hashimoto@gmail.com";
@@ -13528,7 +13528,7 @@ List of active NixOS maintainers.
     github = "jvanbruegge";
     githubId = 1529052;
     name = "Jan van Brügge";
-    keys = [{fingerprint = "3513 5CE5 77AD 711F 3825  9A99 3665 72BE 7D6C 78A2";}];
+    keys = [ { fingerprint = "3513 5CE5 77AD 711F 3825  9A99 3665 72BE 7D6C 78A2"; } ];
   };
   jwatt = {
     email = "jwatt@broken.watch";
@@ -13541,7 +13541,7 @@ List of active NixOS maintainers.
     github = "jwiegley";
     githubId = 8460;
     name = "John Wiegley";
-    keys = [{fingerprint = "4710 CF98 AF9B 327B B80F  60E1 46C4 BD1A 7AC1 4BA2";}];
+    keys = [ { fingerprint = "4710 CF98 AF9B 327B B80F  60E1 46C4 BD1A 7AC1 4BA2"; } ];
   };
   jwijenbergh = {
     email = "jeroenwijenbergh@protonmail.com";
@@ -13554,7 +13554,7 @@ List of active NixOS maintainers.
     github = "jwillikers";
     githubId = 19399197;
     name = "Jordan Williams";
-    keys = [{fingerprint = "A6AB 406A F5F1 DE02 CEA3 B6F0 9FB4 2B0E 7F65 7D8C";}];
+    keys = [ { fingerprint = "A6AB 406A F5F1 DE02 CEA3 B6F0 9FB4 2B0E 7F65 7D8C"; } ];
   };
   jwygoda = {
     email = "jaroslaw@wygoda.me";
@@ -13604,14 +13604,14 @@ List of active NixOS maintainers.
     github = "kachick";
     githubId = 1180335;
     name = "Kenichi Kamiya";
-    keys = [{fingerprint = "9121 5D87 20CA B405 C63F  24D2 EF6E 574D 040A E2A5";}];
+    keys = [ { fingerprint = "9121 5D87 20CA B405 C63F  24D2 EF6E 574D 040A E2A5"; } ];
   };
   kaction = {
     name = "Dmitry Bogatov";
     email = "KAction@disroot.org";
     github = "KAction";
     githubId = 44864956;
-    keys = [{fingerprint = "3F87 0A7C A7B4 3731 2F13  6083 749F D4DF A2E9 4236";}];
+    keys = [ { fingerprint = "3F87 0A7C A7B4 3731 2F13  6083 749F D4DF A2E9 4236"; } ];
   };
   kaeeraa = {
     name = "kaeeraa";
@@ -13661,7 +13661,7 @@ List of active NixOS maintainers.
     email = "kamadorueda@gmail.com";
     github = "kamadorueda";
     githubId = 47480384;
-    keys = [{fingerprint = "2BE3 BAFD 793E A349 ED1F  F00F 04D0 CEAF 916A 9A40";}];
+    keys = [ { fingerprint = "2BE3 BAFD 793E A349 ED1F  F00F 04D0 CEAF 916A 9A40"; } ];
   };
   kamilchm = {
     email = "kamil.chm@gmail.com";
@@ -13674,7 +13674,7 @@ List of active NixOS maintainers.
     email = "me@kamillaova.dev";
     github = "Kamillaova";
     githubId = 54859825;
-    keys = [{fingerprint = "B2D0 AA53 8DBE 60B0 0811  3FC0 2D52 5F67 791E 5834";}];
+    keys = [ { fingerprint = "B2D0 AA53 8DBE 60B0 0811  3FC0 2D52 5F67 791E 5834"; } ];
   };
   kanashimia = {
     email = "chad@redpilled.dev";
@@ -13811,7 +13811,7 @@ List of active NixOS maintainers.
     email = "git@keksgesicht.de";
     github = "Keksgesicht";
     githubId = 32649612;
-    keys = [{fingerprint = "65DF D21C 22A9 E4CD FD1A  0804 C3D7 16E7 29B3 C86A";}];
+    keys = [ { fingerprint = "65DF D21C 22A9 E4CD FD1A  0804 C3D7 16E7 29B3 C86A"; } ];
   };
   keldu = {
     email = "mail@keldu.de";
@@ -13830,7 +13830,7 @@ List of active NixOS maintainers.
     github = "kennyballou";
     githubId = 2186188;
     name = "Kenny Ballou";
-    keys = [{fingerprint = "932F 3E8E 1C0F 4A98 95D7  B8B8 B0CA A28A 0295 8308";}];
+    keys = [ { fingerprint = "932F 3E8E 1C0F 4A98 95D7  B8B8 B0CA A28A 0295 8308"; } ];
   };
   kenran = {
     email = "johannes.maier@mailbox.org";
@@ -13845,7 +13845,7 @@ List of active NixOS maintainers.
     matrix = "@freya:freya.cat";
     github = "kenshineto";
     githubId = 28487599;
-    keys = [{fingerprint = "D9AF 0A42 09B7 C2DE 11A8  84BF ACBC 5536 60D9 993D";}];
+    keys = [ { fingerprint = "D9AF 0A42 09B7 C2DE 11A8  84BF ACBC 5536 60D9 993D"; } ];
   };
   kentjames = {
     email = "jameschristopherkent@gmail.com";
@@ -13876,7 +13876,7 @@ List of active NixOS maintainers.
     github = "kevincox";
     githubId = 494012;
     name = "Kevin Cox";
-    keys = [{fingerprint = "B66B 891D D83B 0E67 7D84 FC30 9BB9 2CC1 552E 99AA";}];
+    keys = [ { fingerprint = "B66B 891D D83B 0E67 7D84 FC30 9BB9 2CC1 552E 99AA"; } ];
   };
   kevingimbel = {
     email = "kevin@gimbel.dev";
@@ -13934,7 +13934,7 @@ List of active NixOS maintainers.
     github = "kgtkr";
     githubId = 17868838;
     name = "kgtkr";
-    keys = [{fingerprint = "B30D BE93 81E0 3D5D F301 88C8 1F6E B951 9F57 3241";}];
+    keys = [ { fingerprint = "B30D BE93 81E0 3D5D F301 88C8 1F6E B951 9F57 3241"; } ];
   };
   khaneliman = {
     email = "khaneliman12@gmail.com";
@@ -13959,7 +13959,7 @@ List of active NixOS maintainers.
     github = "khrj";
     githubId = 44947946;
     name = "Khushraj Rathod";
-    keys = [{fingerprint = "1988 3FD8 EA2E B4EC 0A93  1E22 B77B 2A40 E770 2F19";}];
+    keys = [ { fingerprint = "1988 3FD8 EA2E B4EC 0A93  1E22 B77B 2A40 E770 2F19"; } ];
   };
   kiara = {
     name = "kiara";
@@ -14128,7 +14128,7 @@ List of active NixOS maintainers.
     github = "kittywitch";
     githubId = 67870215;
     name = "Kat Inskip";
-    keys = [{fingerprint = "9CC6 44B5 69CD A59B C874  C4C9 E8DD E3ED 1C90 F3A0";}];
+    keys = [ { fingerprint = "9CC6 44B5 69CD A59B C874  C4C9 E8DD E3ED 1C90 F3A0"; } ];
   };
   kivikakk = {
     email = "ashe@kivikakk.ee";
@@ -14190,7 +14190,7 @@ List of active NixOS maintainers.
     name = "Fiona Behrens";
     github = "kloenk";
     githubId = 12898828;
-    keys = [{fingerprint = "B44A DFDF F869 A66A 3FDF  DD8B 8609 A7B5 19E5 E342";}];
+    keys = [ { fingerprint = "B44A DFDF F869 A66A 3FDF  DD8B 8609 A7B5 19E5 E342"; } ];
   };
   kmatasfp = {
     email = "el-development@protonmail.com";
@@ -14263,8 +14263,8 @@ List of active NixOS maintainers.
     github = "koibtw";
     githubId = 75480869;
     keys = [
-      {fingerprint = "00F6 1623 FB56 BC5B B709  4E63 4CE6 C117 2DF6 BE79";}
-      {fingerprint = "5A53 0832 DA91 20B0 CA57  DDB6 7CBD B58E CF1D 3478";}
+      { fingerprint = "00F6 1623 FB56 BC5B B709  4E63 4CE6 C117 2DF6 BE79"; }
+      { fingerprint = "5A53 0832 DA91 20B0 CA57  DDB6 7CBD B58E CF1D 3478"; }
     ];
   };
   kolaente = {
@@ -14388,7 +14388,7 @@ List of active NixOS maintainers.
     github = "kozm9000";
     githubId = 80588292;
     name = "Roman Balashov";
-    keys = [{fingerprint = "E5A5 700D 96ED 42F2 13D4  D16B 2E79 1278 5DDB 96B5";}];
+    keys = [ { fingerprint = "E5A5 700D 96ED 42F2 13D4  D16B 2E79 1278 5DDB 96B5"; } ];
   };
   kpbaks = {
     email = "kristoffer.pbs@gmail.com";
@@ -14468,7 +14468,7 @@ List of active NixOS maintainers.
     github = "krishnans2006";
     githubId = 62958782;
     name = "Krishnan Shankar";
-    keys = [{fingerprint = "A30C 1843 F470 4843 5D54  3D68 29CB 06A8 40D0 E14A";}];
+    keys = [ { fingerprint = "A30C 1843 F470 4843 5D54  3D68 29CB 06A8 40D0 E14A"; } ];
   };
   kristian-brucaj = {
     email = "kbrucaj@gmail.com";
@@ -14598,14 +14598,14 @@ List of active NixOS maintainers.
     github = "kugland";
     githubId = 1173932;
     name = "André Kugland";
-    keys = [{fingerprint = "6A62 5E60 E3FF FCAE B3AA  50DC 1DA9 3817 80CD D833";}];
+    keys = [ { fingerprint = "6A62 5E60 E3FF FCAE B3AA  50DC 1DA9 3817 80CD D833"; } ];
   };
   kuglimon = {
     name = "Tatu Argillander";
     email = "tatu.argillander@kouralabs.com";
     github = "kuglimon";
     githubId = 629430;
-    keys = [{fingerprint = "2843 750C B1AB E256 94BE  40E2 D843 D30B 42CA 0E2D";}];
+    keys = [ { fingerprint = "2843 750C B1AB E256 94BE  40E2 D843 D30B 42CA 0E2D"; } ];
   };
   kulczwoj = {
     name = "Wojciech Kulczycki";
@@ -14683,7 +14683,7 @@ List of active NixOS maintainers.
     matrix = "@kwaa:matrix.org";
     github = "kwaa";
     githubId = 50108258;
-    keys = [{fingerprint = "ABCB A12F 1A8E 3CCC F10B  5109 4444 7777 3333 4444";}];
+    keys = [ { fingerprint = "ABCB A12F 1A8E 3CCC F10B  5109 4444 7777 3333 4444"; } ];
   };
   kwohlfahrt = {
     email = "kai.wohlfahrt@gmail.com";
@@ -14719,7 +14719,7 @@ List of active NixOS maintainers.
     github = "KyleOndy";
     githubId = 1640900;
     name = "Kyle Ondy";
-    keys = [{fingerprint = "3C79 9D26 057B 64E6 D907  B0AC DB0E 3C33 491F 91C9";}];
+    keys = [ { fingerprint = "3C79 9D26 057B 64E6 D907  B0AC DB0E 3C33 491F 91C9"; } ];
   };
   kylerisse = {
     name = "Kyle Risse";
@@ -14734,7 +14734,7 @@ List of active NixOS maintainers.
     github = "kylesferrazza";
     githubId = 6677292;
 
-    keys = [{fingerprint = "5A9A 1C9B 2369 8049 3B48  CF5B 81A1 5409 4816 2372";}];
+    keys = [ { fingerprint = "5A9A 1C9B 2369 8049 3B48  CF5B 81A1 5409 4816 2372"; } ];
   };
   l0b0 = {
     email = "victor@engmark.name";
@@ -14783,7 +14783,7 @@ List of active NixOS maintainers.
     email = "iam@lach.pw";
     github = "CertainLach";
     githubId = 6235312;
-    keys = [{fingerprint = "323C 95B5 DBF7 2D74 8570  C0B7 40B5 D694 8143 175F";}];
+    keys = [ { fingerprint = "323C 95B5 DBF7 2D74 8570  C0B7 40B5 D694 8143 175F"; } ];
     name = "Yaroslav Bolyukin";
   };
   lachrymal = {
@@ -14808,7 +14808,7 @@ List of active NixOS maintainers.
     email = "joseph@lafreniere.xyz";
     github = "lafrenierejm";
     githubId = 11155300;
-    keys = [{fingerprint = "0375 DD9A EDD1 68A3 ADA3  9EBA EE23 6AA0 141E FCA3";}];
+    keys = [ { fingerprint = "0375 DD9A EDD1 68A3 ADA3  9EBA EE23 6AA0 141E FCA3"; } ];
     name = "Joseph LaFreniere";
   };
   lagoja = {
@@ -14965,7 +14965,7 @@ List of active NixOS maintainers.
     email = "leana.jiang+git@icloud.com";
     github = "leana8959";
     githubId = 87855546;
-    keys = [{fingerprint = "3659 D5C8 7A4B C5D7 699B  37D8 4E88 7A4C A971 4ADA";}];
+    keys = [ { fingerprint = "3659 D5C8 7A4B C5D7 699B  37D8 4E88 7A4C A971 4ADA"; } ];
   };
   lebastr = {
     email = "lebastr@gmail.com";
@@ -14977,14 +14977,14 @@ List of active NixOS maintainers.
     name = "Lucius Hu";
     github = "lebensterben";
     githubId = 1222865;
-    keys = [{fingerprint = "80C6 77F2 ED0B E732 3835 A8D3 7E47 4E82 E29B 5A7A";}];
+    keys = [ { fingerprint = "80C6 77F2 ED0B E732 3835 A8D3 7E47 4E82 E29B 5A7A"; } ];
   };
   lecoqjacob = {
     name = "Jacob LeCoq";
     email = "lecoqjacob@gmail.com";
     githubId = 9278174;
     github = "HexSleeves";
-    keys = [{fingerprint = "C505 1E8B 06AC 1776 6875  1B60 93AF DAD0 10B3 CB8D";}];
+    keys = [ { fingerprint = "C505 1E8B 06AC 1776 6875  1B60 93AF DAD0 10B3 CB8D"; } ];
   };
   ledif = {
     email = "refuse@gmail.com";
@@ -15019,7 +15019,7 @@ List of active NixOS maintainers.
     github = "leifhelm";
     githubId = 31693262;
     name = "Jakob Leifhelm";
-    keys = [{fingerprint = "4A82 F68D AC07 9FFD 8BF0  89C4 6817 AA02 3810 0822";}];
+    keys = [ { fingerprint = "4A82 F68D AC07 9FFD 8BF0  89C4 6817 AA02 3810 0822"; } ];
   };
   leiserfg = {
     email = "leiserfg@gmail.com";
@@ -15063,12 +15063,12 @@ List of active NixOS maintainers.
     github = "LennyPenny";
     githubId = 4027243;
     matrix = "@lenny:flipdot.org";
-    keys = [{fingerprint = "6D63 2D4D 0CFE 8D53 F5FD  C7ED 738F C800 6E9E A634";}];
+    keys = [ { fingerprint = "6D63 2D4D 0CFE 8D53 F5FD  C7ED 738F C800 6E9E A634"; } ];
   };
   leo248 = {
     github = "leo248";
     githubId = 95365184;
-    keys = [{fingerprint = "81E3 418D C1A2 9687 2C4D  96DC BB1A 818F F295 26D2";}];
+    keys = [ { fingerprint = "81E3 418D C1A2 9687 2C4D  96DC BB1A 818F F295 26D2"; } ];
     name = "leo248";
   };
   leo60228 = {
@@ -15077,7 +15077,7 @@ List of active NixOS maintainers.
     github = "leo60228";
     githubId = 8355305;
     name = "leo60228";
-    keys = [{fingerprint = "5BE4 98D5 1C24 2CCD C21A  4604 AC6F 4BA0 78E6 7833";}];
+    keys = [ { fingerprint = "5BE4 98D5 1C24 2CCD C21A  4604 AC6F 4BA0 78E6 7833"; } ];
   };
   leona = {
     email = "nix@leona.is";
@@ -15100,7 +15100,7 @@ List of active NixOS maintainers.
   leonm1 = {
     github = "leonm1";
     githubId = 32306579;
-    keys = [{fingerprint = "C12D F14B DC9D 64E1 44C3  4D8A 755C DA4E 5923 416A";}];
+    keys = [ { fingerprint = "C12D F14B DC9D 64E1 44C3  4D8A 755C DA4E 5923 416A"; } ];
     matrix = "@mattleon:matrix.org";
     name = "Matt Leon";
   };
@@ -15158,7 +15158,7 @@ List of active NixOS maintainers.
     email = "lexugeyky@outlook.com";
     github = "LEXUGE";
     githubId = 13804737;
-    keys = [{fingerprint = "7FE2 113A A08B 695A C8B8  DDE6 AE53 B4C2 E58E DD45";}];
+    keys = [ { fingerprint = "7FE2 113A A08B 695A C8B8  DDE6 AE53 B4C2 E58E DD45"; } ];
   };
   lf- = {
     name = "Jade Lovelace";
@@ -15231,7 +15231,7 @@ List of active NixOS maintainers.
     github = "Liassica";
     githubId = 115422798;
     name = "Liassica";
-    keys = [{fingerprint = "83BE 3033 6164 B971 FA82  7036 0D34 0E59 4980 7BDD";}];
+    keys = [ { fingerprint = "83BE 3033 6164 B971 FA82  7036 0D34 0E59 4980 7BDD"; } ];
   };
   liberodark = {
     email = "liberodark@gmail.com";
@@ -15318,7 +15318,7 @@ List of active NixOS maintainers.
     email = "olai@olai.dev";
     github = "LilleAila";
     githubId = 67327023;
-    keys = [{fingerprint = "8185 29F9 BB4C 33F0 69BB  9782 D1AC CDCF 2B9B 9799";}];
+    keys = [ { fingerprint = "8185 29F9 BB4C 33F0 69BB  9782 D1AC CDCF 2B9B 9799"; } ];
   };
   lillecarl = {
     name = "Carl Andersson";
@@ -15364,7 +15364,7 @@ List of active NixOS maintainers.
     matrix = "@me:linj.tech";
     github = "jian-lin";
     githubId = 75130626;
-    keys = [{fingerprint = "80EE AAD8 43F9 3097 24B5  3D7E 27E9 7B91 E63A 7FF8";}];
+    keys = [ { fingerprint = "80EE AAD8 43F9 3097 24B5  3D7E 27E9 7B91 E63A 7FF8"; } ];
   };
   link00000000 = {
     email = "crandall.logan@gmail.com";
@@ -15434,7 +15434,7 @@ List of active NixOS maintainers.
     github = "livnev";
     githubId = 3964494;
     name = "Lev Livnev";
-    keys = [{fingerprint = "74F5 E5CC 19D3 B5CB 608F  6124 68FF 81E6 A785 0F49";}];
+    keys = [ { fingerprint = "74F5 E5CC 19D3 B5CB 608F  6124 68FF 81E6 A785 0F49"; } ];
   };
   liyangau = {
     email = "d@aufomm.com";
@@ -15489,7 +15489,7 @@ List of active NixOS maintainers.
     github = "LoCrealloc";
     githubId = 64095253;
     name = "LoC";
-    keys = [{fingerprint = "DCCE F73B 209A 6024 CAE7  F926 5563 EB4A 8634 4F15";}];
+    keys = [ { fingerprint = "DCCE F73B 209A 6024 CAE7  F926 5563 EB4A 8634 4F15"; } ];
   };
   locallycompact = {
     email = "dan.firth@homotopic.tech";
@@ -15503,7 +15503,7 @@ List of active NixOS maintainers.
     github = "lockejan";
     githubId = 25434434;
     name = "Jan Schmitt";
-    keys = [{fingerprint = "1763 9903 2D7C 5B82 5D5A  0EAD A2BC 3C6F 1435 1991";}];
+    keys = [ { fingerprint = "1763 9903 2D7C 5B82 5D5A  0EAD A2BC 3C6F 1435 1991"; } ];
   };
   locnide = {
     email = "locnide@alpaga.dev";
@@ -15596,7 +15596,7 @@ List of active NixOS maintainers.
     matrix = "@lordmzte:mzte.de";
     github = "LordMZTE";
     githubId = 28735087;
-    keys = [{fingerprint = "AB47 3D70 53D2 74CA DC2C  230C B648 02DC 33A6 4FF6";}];
+    keys = [ { fingerprint = "AB47 3D70 53D2 74CA DC2C  230C B648 02DC 33A6 4FF6"; } ];
   };
   lorenz = {
     name = "Lorenz Brun";
@@ -15652,7 +15652,7 @@ List of active NixOS maintainers.
     github = "lovesegfault";
     githubId = 7243783;
     name = "Bernardo Meurer";
-    keys = [{fingerprint = "F193 7596 57D5 6DA4 CCD4  786B F4C0 D53B 8D14 C246";}];
+    keys = [ { fingerprint = "F193 7596 57D5 6DA4 CCD4  786B F4C0 D53B 8D14 C246"; } ];
   };
   lowfatcomputing = {
     email = "andreas.wagner@lowfatcomputing.org";
@@ -15672,7 +15672,7 @@ List of active NixOS maintainers.
     github = "loispostula";
     githubId = 1423612;
     name = "Loïs Postula";
-    keys = [{fingerprint = "0B4A E7C7 D3B7 53F5 3B3D  774C 3819 3C6A 09C3 9ED1";}];
+    keys = [ { fingerprint = "0B4A E7C7 D3B7 53F5 3B3D  774C 3819 3C6A 09C3 9ED1"; } ];
   };
   lrewega = {
     email = "lrewega@c32.ca";
@@ -15716,7 +15716,7 @@ List of active NixOS maintainers.
     githubId = 153414530;
     matrix = "@ltstf1re:converser.eu";
     name = "Little Starfire";
-    keys = [{fingerprint = "FE6C C3C9 2ACF 4367 2B56  5B22 8603 2ACC 051A 873D";}];
+    keys = [ { fingerprint = "FE6C C3C9 2ACF 4367 2B56  5B22 8603 2ACC 051A 873D"; } ];
   };
   lu15w1r7h = {
     email = "lwirth2000@gmail.com";
@@ -15741,7 +15741,7 @@ List of active NixOS maintainers.
     github = "lucas-deangelis";
     githubId = 55180995;
     name = "Lucas De Angelis";
-    keys = [{fingerprint = "3C8B D3AD 93BB 1F36 B8FF  30BD 8627 E5ED F74B 5BF4";}];
+    keys = [ { fingerprint = "3C8B D3AD 93BB 1F36 B8FF  30BD 8627 E5ED F74B 5BF4"; } ];
   };
   lucasbergman = {
     email = "lucas@bergmans.us";
@@ -15808,7 +15808,7 @@ List of active NixOS maintainers.
     github = "ludovicopiero";
     githubId = 44255157;
     name = "Ludovico Piero";
-    keys = [{fingerprint = "72CA 4F61 46C6 0DAB 6193  4D35 3911 DD27 6CFE 779C";}];
+    keys = [ { fingerprint = "72CA 4F61 46C6 0DAB 6193  4D35 3911 DD27 6CFE 779C"; } ];
   };
   lufia = {
     email = "lufia@lufia.org";
@@ -15821,7 +15821,7 @@ List of active NixOS maintainers.
     email = "luflosi@luflosi.de";
     github = "Luflosi";
     githubId = 15217907;
-    keys = [{fingerprint = "66D1 3048 2B5F 2069 81A6  6B83 6F98 7CCF 224D 20B9";}];
+    keys = [ { fingerprint = "66D1 3048 2B5F 2069 81A6  6B83 6F98 7CCF 224D 20B9"; } ];
   };
   luftmensch-luftmensch = {
     email = "valentinobocchetti59@gmail.com";
@@ -15840,7 +15840,7 @@ List of active NixOS maintainers.
     github = "propet";
     githubId = 8515861;
     name = "Luis D. Aranda Sánchez";
-    keys = [{fingerprint = "AB7C 81F4 9E07 CC64 F3E7  BC25 DCAC C6F4 AAFC C04E";}];
+    keys = [ { fingerprint = "AB7C 81F4 9E07 CC64 F3E7  BC25 DCAC C6F4 AAFC C04E"; } ];
   };
   luisnquin = {
     email = "lpaandres2020@gmail.com";
@@ -15867,7 +15867,7 @@ List of active NixOS maintainers.
     name = "Luiz Ribeiro";
     github = "luizribeiro";
     githubId = 112069;
-    keys = [{fingerprint = "97A0 AE5E 03F3 499B 7D7A  65C6 76A4 1432 37EF 5817";}];
+    keys = [ { fingerprint = "97A0 AE5E 03F3 499B 7D7A  65C6 76A4 1432 37EF 5817"; } ];
   };
   lukas-heiligenbrunner = {
     email = "lukas.heiligenbrunner@gmail.com";
@@ -16057,7 +16057,7 @@ List of active NixOS maintainers.
     email = "umutinanerdogan@proton.me";
     github = "lzcunt";
     githubId = 40492846;
-    keys = [{fingerprint = "B766 7717 1644 5ABC DE82  94AA 4679 BF7D CC04 4783";}];
+    keys = [ { fingerprint = "B766 7717 1644 5ABC DE82  94AA 4679 BF7D CC04 4783"; } ];
     matrix = "@sananatheskenana:matrix.org";
     name = "sanana the skenana";
   };
@@ -16101,7 +16101,7 @@ List of active NixOS maintainers.
     name = "Michael Hollingworth";
     github = "m3l6h";
     githubId = 8094643;
-    keys = [{fingerprint = "BAA9 7711 58CA D457 B4AE  8B06 8188 423D 2FA2 0A65";}];
+    keys = [ { fingerprint = "BAA9 7711 58CA D457 B4AE  8B06 8188 423D 2FA2 0A65"; } ];
   };
   ma27 = {
     email = "maximilian@mbosch.me";
@@ -16121,7 +16121,7 @@ List of active NixOS maintainers.
     email = "max@haland.org";
     github = "mabster314";
     githubId = 5741741;
-    keys = [{fingerprint = "71EF 8F1F 0C24 8B4D 5CDC 1B47 74B3 D790 77EE 37A8";}];
+    keys = [ { fingerprint = "71EF 8F1F 0C24 8B4D 5CDC 1B47 74B3 D790 77EE 37A8"; } ];
   };
   mac-chaffee = {
     name = "Mac Chaffee";
@@ -16133,7 +16133,7 @@ List of active NixOS maintainers.
     name = "Ian Macalinao";
     github = "macalinao";
     githubId = 401263;
-    keys = [{fingerprint = "1147 43F1 E707 6F3E 6F4B  2C96 B9A8 B592 F126 F8E8";}];
+    keys = [ { fingerprint = "1147 43F1 E707 6F3E 6F4B  2C96 B9A8 B592 F126 F8E8"; } ];
   };
   macbucheron = {
     name = "Nathan Deprat";
@@ -16146,7 +16146,7 @@ List of active NixOS maintainers.
     matrix = "@macronova:invariantspace.com";
     github = "Sicheng-Pan";
     githubId = 60079945;
-    keys = [{fingerprint = "7590 C9DD E19D 4497 9EE9  0B14 CE96 9670 FB4B 4A56";}];
+    keys = [ { fingerprint = "7590 C9DD E19D 4497 9EE9  0B14 CE96 9670 FB4B 4A56"; } ];
   };
   madebydamo = {
     email = "damian.d.moser@gmail.com";
@@ -16179,7 +16179,7 @@ List of active NixOS maintainers.
     github = "m-rey";
     githubId = 42996147;
     name = "Mæve";
-    keys = [{fingerprint = "96C9 D086 CC9D 7BD7 EF24  80E2 9168 796A 1CC3 AEA2";}];
+    keys = [ { fingerprint = "96C9 D086 CC9D 7BD7 EF24  80E2 9168 796A 1CC3 AEA2"; } ];
   };
   maeve-oake = {
     email = "maeve@oa.ke";
@@ -16194,7 +16194,7 @@ List of active NixOS maintainers.
     githubId = 41077433;
     name = "Maevi";
     # assuming my nameservers are up: gpg --auto-key-locate clear,nodefault,cert,dane --locate-keys me@maevi.net
-    keys = [{fingerprint = "A176 4D41 E826 A6E5 A5A1  8231 7670 F0F0 C946 12F4";}];
+    keys = [ { fingerprint = "A176 4D41 E826 A6E5 A5A1  8231 7670 F0F0 C946 12F4"; } ];
   };
   mafo = {
     email = "Marc.Fontaine@gmx.de";
@@ -16213,8 +16213,8 @@ List of active NixOS maintainers.
     github = "magistau";
     githubId = 43097806;
     keys = [
-      {fingerprint = "C7EA B182 2AB1 246C 0FB8  DD72 0514 0B67 902C D3AF";}
-      {fingerprint = "DA77 EDDB 4AF5 244C 665E  9176 A05E A86A 5834 1AA8";}
+      { fingerprint = "C7EA B182 2AB1 246C 0FB8  DD72 0514 0B67 902C D3AF"; }
+      { fingerprint = "DA77 EDDB 4AF5 244C 665E  9176 A05E A86A 5834 1AA8"; }
     ];
   };
   magneticflux- = {
@@ -16222,7 +16222,7 @@ List of active NixOS maintainers.
     github = "magneticflux-";
     githubId = 9124288;
     name = "Mitchell Skaggs";
-    keys = [{fingerprint = "CA2A 3324 43A7 BD99 8FCE  DFC4 4EB0 FECB 84AE 8967";}];
+    keys = [ { fingerprint = "CA2A 3324 43A7 BD99 8FCE  DFC4 4EB0 FECB 84AE 8967"; } ];
   };
   magnetophon = {
     email = "bart@magnetophon.nl";
@@ -16271,7 +16271,7 @@ List of active NixOS maintainers.
     githubId = 19927330;
     name = "Maiko Tan";
     keys = [
-      {fingerprint = "9C68 989F ECF9 8993 3225  96DD 970A 6794 990C 52AE";}
+      { fingerprint = "9C68 989F ECF9 8993 3225  96DD 970A 6794 990C 52AE"; }
     ];
   };
   maj0e = {
@@ -16314,7 +16314,7 @@ List of active NixOS maintainers.
     github = "makuru-org";
     githubId = 58048293;
     name = "Makuru";
-    keys = [{fingerprint = "5B22 7123 362F DEF1 8F79  BF2B 4792 3A0F EEB5 51C7";}];
+    keys = [ { fingerprint = "5B22 7123 362F DEF1 8F79  BF2B 4792 3A0F EEB5 51C7"; } ];
   };
   malbarbo = {
     email = "malbarbo@gmail.com";
@@ -16327,7 +16327,7 @@ List of active NixOS maintainers.
     email = "abdelmalik.najhi@stud.hs-kempten.de";
     github = "malikwirin";
     githubId = 117918464;
-    keys = [{fingerprint = "B5ED 595C 8C7E 133C 6B68  63C8 CFEF 1E35 0351 F72D";}];
+    keys = [ { fingerprint = "B5ED 595C 8C7E 133C 6B68  63C8 CFEF 1E35 0351 F72D"; } ];
   };
   malo = {
     email = "mbourgon@gmail.com";
@@ -16386,7 +16386,7 @@ List of active NixOS maintainers.
     email = "me@mange.dev";
     github = "Mange";
     githubId = 1599;
-    keys = [{fingerprint = "2EA6 F4AA 110A 1BF2 2275  19A9 0443 C69F 6F02 2CDE";}];
+    keys = [ { fingerprint = "2EA6 F4AA 110A 1BF2 2275  19A9 0443 C69F 6F02 2CDE"; } ];
   };
   mangoiv = {
     email = "contact@mangoiv.com";
@@ -16454,7 +16454,7 @@ List of active NixOS maintainers.
     github = "marcin-serwin";
     githubId = 12128106;
     email = "marcin@serwin.dev";
-    keys = [{fingerprint = "F311 FA15 1A66 1875 0C4D  A88D 82F5 C70C DC49 FD1D";}];
+    keys = [ { fingerprint = "F311 FA15 1A66 1875 0C4D  A88D 82F5 C70C DC49 FD1D"; } ];
   };
   marcovergueira = {
     email = "vergueira.marco@gmail.com";
@@ -16623,7 +16623,7 @@ List of active NixOS maintainers.
     github = "marzipankaiser";
     githubId = 2551444;
     name = "Marcial Gaißert";
-    keys = [{fingerprint = "B573 5118 0375 A872 FBBF  7770 B629 036B E399 EEE9";}];
+    keys = [ { fingerprint = "B573 5118 0375 A872 FBBF  7770 B629 036B E399 EEE9"; } ];
   };
   masaeedu = {
     email = "masaeedu@gmail.com";
@@ -16830,7 +16830,7 @@ List of active NixOS maintainers.
     name = "Matthieu Barthel";
     github = "MatthieuBarthel";
     githubId = 435534;
-    keys = [{fingerprint = "80EB 0F2B 484A BB80 7BEF  4145 BA23 F10E AADC 2E26";}];
+    keys = [ { fingerprint = "80EB 0F2B 484A BB80 7BEF  4145 BA23 F10E AADC 2E26"; } ];
   };
   matthuszagh = {
     email = "huszaghmatt@gmail.com";
@@ -16862,7 +16862,7 @@ List of active NixOS maintainers.
     githubId = 5046562;
     matrix = "@mattsturg:matrix.org";
     name = "Matt Sturgeon";
-    keys = [{fingerprint = "7082 22EA 1808 E39A 83AC  8B18 4F91 844C ED1A 8299";}];
+    keys = [ { fingerprint = "7082 22EA 1808 E39A 83AC  8B18 4F91 844C ED1A 8299"; } ];
   };
   matusf = {
     email = "matus.ferech@gmail.com";
@@ -16887,7 +16887,7 @@ List of active NixOS maintainers.
     github = "mawis";
     githubId = 2042030;
     name = "Matthias Wimmer";
-    keys = [{fingerprint = "CAEC A12D CE23 37A6 6DFD  17B0 7AC7 631D 70D6 C898";}];
+    keys = [ { fingerprint = "CAEC A12D CE23 37A6 6DFD  17B0 7AC7 631D 70D6 C898"; } ];
   };
   max = {
     email = "max+nixpkgs@privatevoid.net";
@@ -16907,7 +16907,7 @@ List of active NixOS maintainers.
     github = "max-niederman";
     githubId = 19580458;
     name = "Max Niederman";
-    keys = [{fingerprint = "1DE4 424D BF77 1192 5DC4  CF5E 9AED 8814 81D8 444E";}];
+    keys = [ { fingerprint = "1DE4 424D BF77 1192 5DC4  CF5E 9AED 8814 81D8 444E"; } ];
   };
   max06 = {
     email = "max06.net@outlook.com";
@@ -16920,7 +16920,7 @@ List of active NixOS maintainers.
     github = "maxbrunet";
     githubId = 32458727;
     name = "Maxime Brunet";
-    keys = [{fingerprint = "E9A2 EE26 EAC6 B3ED 6C10  61F3 4379 62FF 87EC FE2B";}];
+    keys = [ { fingerprint = "E9A2 EE26 EAC6 B3ED 6C10  61F3 4379 62FF 87EC FE2B"; } ];
   };
   maxdamantus = {
     email = "maxdamantus@gmail.com";
@@ -17077,7 +17077,7 @@ List of active NixOS maintainers.
     github = "mccurdyc";
     githubId = 5546264;
     name = "Colton J. McCurdy";
-    keys = [{fingerprint = "D709 03C8 0BE9 ACDC 14F0  3BFB 77BF E531 397E DE94";}];
+    keys = [ { fingerprint = "D709 03C8 0BE9 ACDC 14F0  3BFB 77BF E531 397E DE94"; } ];
   };
   mcjocobe = {
     email = "josecolomerbel@gmail.com";
@@ -17096,7 +17096,7 @@ List of active NixOS maintainers.
     github = "mcpar-land";
     githubId = 55669980;
     name = "John McParland";
-    keys = [{fingerprint = "39D2 171D D733 C718 DD21  285E B326 E14B 05D8 7A4E";}];
+    keys = [ { fingerprint = "39D2 171D D733 C718 DD21  285E B326 E14B 05D8 7A4E"; } ];
   };
   MCSeekeri = {
     email = "mcseekeri@outlook.com";
@@ -17104,8 +17104,8 @@ List of active NixOS maintainers.
     githubId = 20928094;
     name = "MCSeekeri";
     keys = [
-      {fingerprint = "5922 79AB D9D6 85EB 9D16  754C ECDC AD89 5A38 4A12";}
-      {fingerprint = "0762 A387 F160 76F1 116C  BF13 3276 6666 6666 6666";}
+      { fingerprint = "5922 79AB D9D6 85EB 9D16  754C ECDC AD89 5A38 4A12"; }
+      { fingerprint = "0762 A387 F160 76F1 116C  BF13 3276 6666 6666 6666"; }
     ];
   };
   McSinyx = {
@@ -17115,8 +17115,8 @@ List of active NixOS maintainers.
     matrix = "@cnx:loang.net";
     name = "Nguyễn Gia Phong";
     keys = [
-      {fingerprint = "E90E 11B8 0493 343B 6132  E394 2714 8B2C 06A2 224B";}
-      {fingerprint = "838A FE0D 55DC 074E 360F  943A 84B6 9CE6 F3F6 B767";}
+      { fingerprint = "E90E 11B8 0493 343B 6132  E394 2714 8B2C 06A2 224B"; }
+      { fingerprint = "838A FE0D 55DC 074E 360F  943A 84B6 9CE6 F3F6 B767"; }
     ];
   };
   mcwitt = {
@@ -17154,7 +17154,7 @@ List of active NixOS maintainers.
     github = "mdlayher";
     githubId = 1926905;
     name = "Matt Layher";
-    keys = [{fingerprint = "D709 03C8 0BE9 ACDC 14F0  3BFB 77BF E531 397E DE94";}];
+    keys = [ { fingerprint = "D709 03C8 0BE9 ACDC 14F0  3BFB 77BF E531 397E DE94"; } ];
   };
   mdorman = {
     email = "mdorman@jaunder.io";
@@ -17197,7 +17197,7 @@ List of active NixOS maintainers.
     github = "meator";
     githubId = 67633081;
     name = "meator";
-    keys = [{fingerprint = "7B0F 58A5 E0F1 A2EA 1157  8A73 1A14 CB34 64CB E5BF";}];
+    keys = [ { fingerprint = "7B0F 58A5 E0F1 A2EA 1157  8A73 1A14 CB34 64CB E5BF"; } ];
   };
   meditans = {
     email = "meditans@gmail.com";
@@ -17242,7 +17242,7 @@ List of active NixOS maintainers.
     githubId = 10659529;
     matrix = "@mel:rnrd.eu";
     name = "Mel G.";
-    keys = [{fingerprint = "D75A C286 ACA7 00B4 D8EC  377D 2082 F8EC 11CC 009B";}];
+    keys = [ { fingerprint = "D75A C286 ACA7 00B4 D8EC  377D 2082 F8EC 11CC 009B"; } ];
   };
   melchips = {
     email = "truphemus.francois@gmail.com";
@@ -17279,7 +17279,7 @@ List of active NixOS maintainers.
     github = "melvyn2";
     githubId = 9157412;
     name = "melvyn";
-    keys = [{fingerprint = "232B 9F00 2153 CA86 849C  9224 25A2 B728 0CE3 AFF6";}];
+    keys = [ { fingerprint = "232B 9F00 2153 CA86 849C  9224 25A2 B728 0CE3 AFF6"; } ];
   };
   mephistophiles = {
     email = "mussitantesmortem@gmail.com";
@@ -17399,14 +17399,14 @@ List of active NixOS maintainers.
     github = "mhemeryck";
     githubId = 5445250;
     name = "Martijn Hemeryck";
-    keys = [{fingerprint = "1B47 7ADA 04B4 7A5C E61A  EDE0 1AA3 6833 BC86 F0F1";}];
+    keys = [ { fingerprint = "1B47 7ADA 04B4 7A5C E61A  EDE0 1AA3 6833 BC86 F0F1"; } ];
   };
   mhutter = {
     email = "manuel@hutter.io";
     github = "mhutter";
     githubId = 346819;
     name = "Manuel Hutter";
-    keys = [{fingerprint = "BE27 20A9 0C16 C351 31E0  B2FB FC31 B4E5 4C4C F892";}];
+    keys = [ { fingerprint = "BE27 20A9 0C16 C351 31E0  B2FB FC31 B4E5 4C4C F892"; } ];
   };
   mi-ael = {
     email = "miael.oss.1970@gmail.com";
@@ -17419,13 +17419,13 @@ List of active NixOS maintainers.
     github = "miampf";
     githubId = 111570799;
     name = "Mia Motte Mallon";
-    keys = [{fingerprint = "7008 92AA 6F32 8CAC 8740  0070 EF03 9364 B5B6 886C";}];
+    keys = [ { fingerprint = "7008 92AA 6F32 8CAC 8740  0070 EF03 9364 B5B6 886C"; } ];
   };
   miangraham = {
     github = "miangraham";
     githubId = 704580;
     name = "M. Ian Graham";
-    keys = [{fingerprint = "8CE3 2906 516F C4D8 D373  308A E189 648A 55F5 9A9F";}];
+    keys = [ { fingerprint = "8CE3 2906 516F C4D8 D373  308A E189 648A 55F5 9A9F"; } ];
   };
   mib = {
     name = "mib";
@@ -17433,7 +17433,7 @@ List of active NixOS maintainers.
     matrix = "@mib:kanp.ai";
     github = "mibmo";
     githubId = 87388017;
-    keys = [{fingerprint = "AB0D C647 B2F7 86EB 045C 7EFE CF6E 67DE D6DC 1E3F";}];
+    keys = [ { fingerprint = "AB0D C647 B2F7 86EB 045C 7EFE CF6E 67DE D6DC 1E3F"; } ];
   };
   mic92 = {
     email = "joerg@thalheim.io";
@@ -17489,7 +17489,7 @@ List of active NixOS maintainers.
     name = "Michael Glass";
     github = "michaelglass";
     githubId = 60136;
-    keys = [{fingerprint = "46AF 8625 D92A 219B 8E6D  B7F8 9CDD 3769 1649 1385";}];
+    keys = [ { fingerprint = "46AF 8625 D92A 219B 8E6D  B7F8 9CDD 3769 1649 1385"; } ];
   };
   michaelgrahamevans = {
     email = "michaelgrahamevans@gmail.com";
@@ -17502,7 +17502,7 @@ List of active NixOS maintainers.
     name = "Michael Pacheco";
     github = "MichaelPachec0";
     githubId = 48970112;
-    keys = [{fingerprint = "8D12 991F 5558 C501 70B2  779C 7811 46B0 B5F9 5F64";}];
+    keys = [ { fingerprint = "8D12 991F 5558 C501 70B2  779C 7811 46B0 B5F9 5F64"; } ];
   };
   michaelpj = {
     email = "me@michaelpj.com";
@@ -17546,7 +17546,7 @@ List of active NixOS maintainers.
     github = "midchildan";
     githubId = 7343721;
     name = "midchildan";
-    keys = [{fingerprint = "FEF0 AE2D 5449 3482 5F06  40AA 186A 1EDA C5C6 3F83";}];
+    keys = [ { fingerprint = "FEF0 AE2D 5449 3482 5F06  40AA 186A 1EDA C5C6 3F83"; } ];
   };
   midischwarz12 = {
     email = "midischwarz@proton.me";
@@ -17596,7 +17596,7 @@ List of active NixOS maintainers.
     githubId = 826368;
     name = "Mika Tammi";
     matrix = "@oak:universumi.fi";
-    keys = [{fingerprint = "3606 AD2B 342F 70B3 B306  E724 BF5B DF55 A973 5223";}];
+    keys = [ { fingerprint = "3606 AD2B 342F 70B3 B306  E724 BF5B DF55 A973 5223"; } ];
   };
   mikecm = {
     email = "mikecmcleod@gmail.com";
@@ -17639,14 +17639,14 @@ List of active NixOS maintainers.
     github = "mikroskeem";
     githubId = 3490861;
     name = "Mark Vainomaa";
-    keys = [{fingerprint = "DB43 2895 CF68 F0CE D4B7  EF60 DA01 5B05 B5A1 1B22";}];
+    keys = [ { fingerprint = "DB43 2895 CF68 F0CE D4B7  EF60 DA01 5B05 B5A1 1B22"; } ];
   };
   mikut = {
     email = "mikut@mikut.dev";
     github = "Mikutut";
     githubId = 65046942;
     name = "Marcin Mikuła";
-    keys = [{fingerprint = "5547 2A56 AC30 69C9 15C8  B98D 997F 71FA 1D74 6E37";}];
+    keys = [ { fingerprint = "5547 2A56 AC30 69C9 15C8  B98D 997F 71FA 1D74 6E37"; } ];
   };
   milesbreslin = {
     email = "milesbreslin@gmail.com";
@@ -17737,7 +17737,7 @@ List of active NixOS maintainers.
     github = "minijackson";
     githubId = 1200507;
     name = "Rémi Nicole";
-    keys = [{fingerprint = "3196 83D3 9A1B 4DE1 3DC2  51FD FEA8 88C9 F5D6 4F62";}];
+    keys = [ { fingerprint = "3196 83D3 9A1B 4DE1 3DC2  51FD FEA8 88C9 F5D6 4F62"; } ];
   };
   minion3665 = {
     name = "Skyler Grey";
@@ -17745,7 +17745,7 @@ List of active NixOS maintainers.
     matrix = "@minion3665:matrix.org";
     github = "Minion3665";
     githubId = 34243578;
-    keys = [{fingerprint = "D520 AC8D 7C96 9212 5B2B  BD3A 1AFD 1025 6B3C 714D";}];
+    keys = [ { fingerprint = "D520 AC8D 7C96 9212 5B2B  BD3A 1AFD 1025 6B3C 714D"; } ];
   };
   minizilla = {
     email = "m.billyzaelani@gmail.com";
@@ -17795,7 +17795,7 @@ List of active NixOS maintainers.
     github = "mirrorwitch";
     githubId = 146672255;
     name = "mirrorwitch";
-    keys = [{fingerprint = "C3E7 F8C4 9CBC 9320 D360  B117 8516 D0FA 7D8F 58FC";}];
+    keys = [ { fingerprint = "C3E7 F8C4 9CBC 9320 D360  B117 8516 D0FA 7D8F 58FC"; } ];
   };
   Misaka13514 = {
     name = "Misaka13514";
@@ -17803,7 +17803,7 @@ List of active NixOS maintainers.
     matrix = "@misaka13514:matrix.org";
     github = "Misaka13514";
     githubId = 54669781;
-    keys = [{fingerprint = "293B 93D8 A471 059F 85D7  16A6 5BA9 2099 D9BE 2DAA";}];
+    keys = [ { fingerprint = "293B 93D8 A471 059F 85D7  16A6 5BA9 2099 D9BE 2DAA"; } ];
   };
   misilelab = {
     name = "misilelab";
@@ -17823,7 +17823,7 @@ List of active NixOS maintainers.
     githubId = 5727578;
     matrix = "@misterio:matrix.org";
     name = "Gabriel Fontes";
-    keys = [{fingerprint = "7088 C742 1873 E0DB 97FF  17C2 245C AB70 B4C2 25E9";}];
+    keys = [ { fingerprint = "7088 C742 1873 E0DB 97FF  17C2 245C AB70 B4C2 25E9"; } ];
   };
   mistydemeo = {
     email = "misty@axo.dev";
@@ -17891,7 +17891,7 @@ List of active NixOS maintainers.
     github = "mkf";
     githubId = 7753506;
     name = "Michał Krzysztof Feiler";
-    keys = [{fingerprint = "1E36 9940 CC7E 01C4 CFE8  F20A E35C 2D7C 2C6A C724";}];
+    keys = [ { fingerprint = "1E36 9940 CC7E 01C4 CFE8  F20A E35C 2D7C 2C6A C724"; } ];
   };
   mkg = {
     email = "mkg@vt.edu";
@@ -17905,7 +17905,7 @@ List of active NixOS maintainers.
     github = "mkg20001";
     githubId = 7735145;
     name = "Maciej Krüger";
-    keys = [{fingerprint = "E90C BA34 55B3 6236 740C  038F 0D94 8CE1 9CF4 9C5F";}];
+    keys = [ { fingerprint = "E90C BA34 55B3 6236 740C  038F 0D94 8CE1 9CF4 9C5F"; } ];
   };
   mkleczek = {
     name = "Michal Kleczek";
@@ -17924,7 +17924,7 @@ List of active NixOS maintainers.
     github = "mktip";
     githubId = 45905717;
     name = "Mohammad Issa";
-    keys = [{fingerprint = "64BE BF11 96C3 DD7A 443E  8314 1DC0 82FA DE5B A863";}];
+    keys = [ { fingerprint = "64BE BF11 96C3 DD7A 443E  8314 1DC0 82FA DE5B A863"; } ];
   };
   mlaradji = {
     name = "Mohamed Laradji";
@@ -18047,7 +18047,7 @@ List of active NixOS maintainers.
     email = "me@momee.mt";
     github = "momeemt";
     githubId = 43488453;
-    keys = [{fingerprint = "D94F EA9F 5B08 F6A1 7B8F  EB8B ACB5 4F0C BC6A A7C6";}];
+    keys = [ { fingerprint = "D94F EA9F 5B08 F6A1 7B8F  EB8B ACB5 4F0C BC6A A7C6"; } ];
   };
   monaaraj = {
     name = "Mon Aaraj";
@@ -18098,14 +18098,14 @@ List of active NixOS maintainers.
     matrix = "@moraxyc:qaq.li";
     github = "Moraxyc";
     githubId = 69713071;
-    keys = [{fingerprint = "7DD1 A4DF 7DD6 AEEB F07B  1108 8296 4F3A B1D9 DE79";}];
+    keys = [ { fingerprint = "7DD1 A4DF 7DD6 AEEB F07B  1108 8296 4F3A B1D9 DE79"; } ];
   };
   moredread = {
     email = "code@apb.name";
     github = "Moredread";
     githubId = 100848;
     name = "André-Patrick Bubel";
-    keys = [{fingerprint = "4412 38AD CAD3 228D 876C  5455 118C E7C4 24B4 5728";}];
+    keys = [ { fingerprint = "4412 38AD CAD3 228D 876C  5455 118C E7C4 24B4 5728"; } ];
   };
   moretea = {
     email = "maarten@moretea.nl";
@@ -18153,7 +18153,7 @@ List of active NixOS maintainers.
     email = "motiejus@jakstys.lt";
     github = "motiejus";
     githubId = 107720;
-    keys = [{fingerprint = "5F6B 7A8A 92A2 60A4 3704  9BEB 6F13 3A0C 1C28 48D7";}];
+    keys = [ { fingerprint = "5F6B 7A8A 92A2 60A4 3704  9BEB 6F13 3A0C 1C28 48D7"; } ];
     matrix = "@motiejus:jakstys.lt";
     name = "Motiejus Jakštys";
   };
@@ -18200,7 +18200,7 @@ List of active NixOS maintainers.
     matrix = "@mrdev023:matrix.org";
     github = "mrdev023";
     githubId = 11292703;
-    keys = [{fingerprint = "B19E 3F4A 2D80 6AB4 793F  DF2F C73D 37CB ED7B FC77";}];
+    keys = [ { fingerprint = "B19E 3F4A 2D80 6AB4 793F  DF2F C73D 37CB ED7B FC77"; } ];
   };
   mredaelli = {
     email = "massimo@typish.io";
@@ -18267,7 +18267,7 @@ List of active NixOS maintainers.
     name = "Egor Martynov";
     github = "mrtnvgr";
     githubId = 48406064;
-    keys = [{fingerprint = "6FAD DB43 D5A5 FE52 6835  0943 5B33 79E9 81EF 48B1";}];
+    keys = [ { fingerprint = "6FAD DB43 D5A5 FE52 6835  0943 5B33 79E9 81EF 48B1"; } ];
   };
   mrVanDalo = {
     email = "contact@ingolf-wagner.de";
@@ -18281,7 +18281,7 @@ List of active NixOS maintainers.
     name = "Moritz Sanft";
     github = "msanft";
     githubId = 58110325;
-    keys = [{fingerprint = "3CAC 1D21 3D97 88FF 149A  E116 BB8B 30F5 A024 C31C";}];
+    keys = [ { fingerprint = "3CAC 1D21 3D97 88FF 149A  E116 BB8B 30F5 A024 C31C"; } ];
   };
   mschristiansen = {
     email = "mikkel@rheosystems.com";
@@ -18317,7 +18317,7 @@ List of active NixOS maintainers.
     github = "msgilligan";
     githubId = 61612;
     name = "Sean Gilligan";
-    keys = [{fingerprint = "3B66 ACFA D10F 02AA B1D5  2CB1 8DD0 D81D 7D1F C61A";}];
+    keys = [ { fingerprint = "3B66 ACFA D10F 02AA B1D5  2CB1 8DD0 D81D 7D1F C61A"; } ];
   };
   mshnwq = {
     email = "mshnwq.com@gmail.com";
@@ -18402,7 +18402,7 @@ List of active NixOS maintainers.
     email = "pham.matthew+git@protonmail.com";
     github = "mtpham99";
     githubId = 72663763;
-    keys = [{fingerprint = "9656 0514 5815 198E 4EC6  8FCB 7E21 7574 BF8B 385B";}];
+    keys = [ { fingerprint = "9656 0514 5815 198E 4EC6  8FCB 7E21 7574 BF8B 385B"; } ];
   };
   mtreskin = {
     email = "zerthurd@gmail.com";
@@ -18464,7 +18464,7 @@ List of active NixOS maintainers.
     github = "muni-corn";
     githubId = 33523827;
     matrix = "@municorn:matrix.org";
-    keys = [{fingerprint = "2686 7D83 CD74 CCEF 192F  052E 4B21 310A 52B1 5162";}];
+    keys = [ { fingerprint = "2686 7D83 CD74 CCEF 192F  052E 4B21 310A 52B1 5162"; } ];
   };
   munksgaard = {
     name = "Philip Munksgaard";
@@ -18472,7 +18472,7 @@ List of active NixOS maintainers.
     github = "Munksgaard";
     githubId = 230613;
     matrix = "@philip:matrix.munksgaard.me";
-    keys = [{fingerprint = "5658 4D09 71AF E45F CC29 6BD7 4CE6 2A90 EFC0 B9B2";}];
+    keys = [ { fingerprint = "5658 4D09 71AF E45F CC29 6BD7 4CE6 2A90 EFC0 B9B2"; } ];
   };
   mupdt = {
     email = "nix+mupdt@pdtpartners.com";
@@ -18503,7 +18503,7 @@ List of active NixOS maintainers.
     matrix = "@maxime:visonneau.fr";
     github = "mvisonneau";
     githubId = 1761583;
-    keys = [{fingerprint = "EC63 0CEA E8BC 5EE5 5C58  F2E3 150D 6F0A E919 8D24";}];
+    keys = [ { fingerprint = "EC63 0CEA E8BC 5EE5 5C58  F2E3 150D 6F0A E919 8D24"; } ];
   };
   mvnetbiz = {
     email = "mvnetbiz@gmail.com";
@@ -18558,7 +18558,7 @@ List of active NixOS maintainers.
     email = "mymindstorm@evermiss.net";
     github = "mymindstorm";
     githubId = 27789806;
-    keys = [{fingerprint = "52B9 A09F 788F 4D1F 0C94  9EBE EE39 A9F3 0C9D 72B5";}];
+    keys = [ { fingerprint = "52B9 A09F 788F 4D1F 0C94  9EBE EE39 A9F3 0C9D 72B5"; } ];
   };
   mynacol = {
     github = "Mynacol";
@@ -18576,7 +18576,7 @@ List of active NixOS maintainers.
     email = "hi@adamts.me";
     github = "MysteryBlokHed";
     githubId = 13910387;
-    keys = [{fingerprint = "086E EF20 D54E D348 E5BA  6263 16E9 43E6 596F FB4E";}];
+    keys = [ { fingerprint = "086E EF20 D54E D348 E5BA  6263 16E9 43E6 596F FB4E"; } ];
   };
   myypo = {
     email = "nikirsmcgl@gmail.com";
@@ -18608,7 +18608,7 @@ List of active NixOS maintainers.
     github = "n-hass";
     githubId = 72363381;
     name = "n-hass";
-    keys = [{fingerprint = "FDEE 6116 DBA7 8840 7323  4466 A371 5973 2728 A6A6";}];
+    keys = [ { fingerprint = "FDEE 6116 DBA7 8840 7323  4466 A371 5973 2728 A6A6"; } ];
   };
   n00b0ss = {
     email = "nixpkgs@n00b0ss.de";
@@ -18622,7 +18622,7 @@ List of active NixOS maintainers.
     github = "n3oney";
     githubId = 30625554;
     matrix = "@neoney:matrix.org";
-    keys = [{fingerprint = "9E6A 25F2 C1F2 9D76 ED00  1932 1261 173A 01E1 0298";}];
+    keys = [ { fingerprint = "9E6A 25F2 C1F2 9D76 ED00  1932 1261 173A 01E1 0298"; } ];
   };
   n3tshift = {
     email = "n3tshift@tilde.pink";
@@ -18634,7 +18634,7 @@ List of active NixOS maintainers.
     email = "n4ch7@n3831.net";
     github = "N4CH723HR3R";
     githubId = 221765713;
-    keys = [{fingerprint = "C5A6 76E5 DFDD 076B 9B59  ABEC D783 89DC 24B6 4620";}];
+    keys = [ { fingerprint = "C5A6 76E5 DFDD 076B 9B59  ABEC D783 89DC 24B6 4620"; } ];
     matrix = "@n4ch7:n3831.net";
     name = "N4CH723HR3R";
   };
@@ -18643,7 +18643,7 @@ List of active NixOS maintainers.
     email = "nate@n8henrie.com";
     github = "n8henrie";
     githubId = 1234956;
-    "keys" = [{"fingerprint" = "F21A 6194 C9DB 9899 CD09 E24E 434B 2C14 B8C3 3422";}];
+    "keys" = [ { "fingerprint" = "F21A 6194 C9DB 9899 CD09 E24E 434B 2C14 B8C3 3422"; } ];
   };
   nadiaholmquist = {
     name = "Nadia Holmquist Pedersen";
@@ -18692,7 +18692,7 @@ List of active NixOS maintainers.
     github = "nagy";
     githubId = 692274;
     name = "Daniel Nagy";
-    keys = [{fingerprint = "F6AE 2C60 9196 A1BC ECD8  7108 1B8E 8DCB 576F B671";}];
+    keys = [ { fingerprint = "F6AE 2C60 9196 A1BC ECD8  7108 1B8E 8DCB 576F B671"; } ];
   };
   nagymathev = {
     name = "Viktor Nagymathe";
@@ -18704,7 +18704,7 @@ List of active NixOS maintainers.
     github = "trueNAHO";
     githubId = 90870942;
     name = "Noah Pierre Biewesch";
-    keys = [{fingerprint = "5FC6 088A FB1A 609D 4532  F919 0C1C 177B 3B64 68E0";}];
+    keys = [ { fingerprint = "5FC6 088A FB1A 609D 4532  F919 0C1C 177B 3B64 68E0"; } ];
   };
   nalbyuites = {
     email = "ashijit007@gmail.com";
@@ -18741,8 +18741,8 @@ List of active NixOS maintainers.
     github = "nanoyaki";
     githubId = 144328493;
     keys = [
-      {fingerprint = "D89F 440C 6CD7 4753 090F  EC7A 4682 C5CB 4D9D EA3C";}
-      {fingerprint = "5A1D C7CE 51DC 0A85 6DEA  41F7 31A8 CE0D 2E7D 30C3";}
+      { fingerprint = "D89F 440C 6CD7 4753 090F  EC7A 4682 C5CB 4D9D EA3C"; }
+      { fingerprint = "5A1D C7CE 51DC 0A85 6DEA  41F7 31A8 CE0D 2E7D 30C3"; }
     ];
   };
   naora = {
@@ -18772,7 +18772,7 @@ List of active NixOS maintainers.
     github = "nasirhm";
     githubId = 35005234;
     name = "Nasir Hussain";
-    keys = [{fingerprint = "7A10 AB8E 0BEC 566B 090C  9BE3 D812 6E55 9CE7 C35D";}];
+    keys = [ { fingerprint = "7A10 AB8E 0BEC 566B 090C  9BE3 D812 6E55 9CE7 C35D"; } ];
   };
   nasrally = {
     email = "suffer.ring@ya.ru";
@@ -18832,14 +18832,14 @@ List of active NixOS maintainers.
     matrix = "@nki:m.nkagami.me";
     github = "natsukagami";
     githubId = 9061737;
-    keys = [{fingerprint = "5581 26DC 886F E14D 501D  B0F2 D6AD 7B57 A992 460C";}];
+    keys = [ { fingerprint = "5581 26DC 886F E14D 501D  B0F2 D6AD 7B57 A992 460C"; } ];
   };
   natsukium = {
     email = "nixpkgs@natsukium.com";
     github = "natsukium";
     githubId = 25083790;
     name = "Tomoya Otabi";
-    keys = [{fingerprint = "3D14 6004 004C F882 D519  6CD4 9EA4 5A31 DB99 4C53";}];
+    keys = [ { fingerprint = "3D14 6004 004C F882 D519  6CD4 9EA4 5A31 DB99 4C53"; } ];
   };
   natto1784 = {
     email = "natto@weirdnatto.in";
@@ -18852,7 +18852,7 @@ List of active NixOS maintainers.
     github = "naufik";
     githubId = 8577904;
     name = "Naufal Fikri";
-    keys = [{fingerprint = "1575 D651 E31EC 6117A CF0AA C1A3B 8BBC A515 8835";}];
+    keys = [ { fingerprint = "1575 D651 E31EC 6117A CF0AA C1A3B 8BBC A515 8835"; } ];
   };
   naxdy = {
     name = "Naxdy";
@@ -18860,7 +18860,7 @@ List of active NixOS maintainers.
     matrix = "@naxdy:naxdy.org";
     github = "Naxdy";
     githubId = 4532582;
-    keys = [{fingerprint = "BDEA AB07 909D B96F 4106 85F1 CC15 0758 46BC E91B";}];
+    keys = [ { fingerprint = "BDEA AB07 909D B96F 4106 85F1 CC15 0758 46BC E91B"; } ];
   };
   nazarewk = {
     name = "Krzysztof Nazarewski";
@@ -18868,7 +18868,7 @@ List of active NixOS maintainers.
     matrix = "@nazarewk:matrix.org";
     github = "nazarewk";
     githubId = 3494992;
-    keys = [{fingerprint = "4BFF 0614 03A2 47F0 AA0B 4BC4 916D 8B67 2418 92AE";}];
+    keys = [ { fingerprint = "4BFF 0614 03A2 47F0 AA0B 4BC4 916D 8B67 2418 92AE"; } ];
   };
   nbr = {
     github = "nbr";
@@ -18894,7 +18894,7 @@ List of active NixOS maintainers.
     github = "ncfavier";
     githubId = 4323933;
     name = "Naïm Favier";
-    keys = [{fingerprint = "F3EB 4BBB 4E71 99BC 299C  D4E9 95AF CE82 1190 8325";}];
+    keys = [ { fingerprint = "F3EB 4BBB 4E71 99BC 299C  D4E9 95AF CE82 1190 8325"; } ];
   };
   nckx = {
     email = "github@tobias.gr";
@@ -19027,7 +19027,7 @@ List of active NixOS maintainers.
     email = "me@netali.de";
     github = "NetaliDev";
     githubId = 15304894;
-    keys = [{fingerprint = "F729 2594 6F58 0B05 8FB3  F271 9C55 E636 426B 40A9";}];
+    keys = [ { fingerprint = "F729 2594 6F58 0B05 8FB3  F271 9C55 E636 426B 40A9"; } ];
   };
   netbrain = {
     email = "kim@heldig.org";
@@ -19047,7 +19047,7 @@ List of active NixOS maintainers.
     matrix = "@netfox:catgirl.cloud";
     github = "0xnetfox";
     githubId = 97521402;
-    keys = [{fingerprint = "E8E9 43D7 EB83 DB77 E41C  D87F 9C77 CB70 F2E6 3EF7";}];
+    keys = [ { fingerprint = "E8E9 43D7 EB83 DB77 E41C  D87F 9C77 CB70 F2E6 3EF7"; } ];
   };
   netixx = {
     email = "dev.espinetfrancois@gmail.com";
@@ -19066,7 +19066,7 @@ List of active NixOS maintainers.
     name = "Nettika";
     github = "nettika-cat";
     githubId = 131948390;
-    keys = [{fingerprint = "6AC6 0C6F FA92 94AD AEA7  8C03 C357 EE70 D502 7BCC";}];
+    keys = [ { fingerprint = "6AC6 0C6F FA92 94AD AEA7  8C03 C357 EE70 D502 7BCC"; } ];
   };
   networkexception = {
     name = "networkException";
@@ -19074,7 +19074,7 @@ List of active NixOS maintainers.
     matrix = "@networkexception:nwex.de";
     github = "networkException";
     githubId = 42888162;
-    keys = [{fingerprint = "A0B9 48C5 A263 55C2 035F  8567 FBB7 2A94 52D9 1A72";}];
+    keys = [ { fingerprint = "A0B9 48C5 A263 55C2 035F  8567 FBB7 2A94 52D9 1A72"; } ];
   };
   neural-blade = {
     name = "Carmelo Scaccianoce";
@@ -19086,7 +19086,7 @@ List of active NixOS maintainers.
     name = "Neurofibromin";
     github = "Neurofibromin";
     githubId = 125222560;
-    keys = [{fingerprint = "9F9B FE94 618A D266 67BD 2821 4F67 1AFA D8D4 428B";}];
+    keys = [ { fingerprint = "9F9B FE94 618A D266 67BD 2821 4F67 1AFA D8D4 428B"; } ];
   };
   neverbehave = {
     email = "i@never.pet";
@@ -19154,7 +19154,7 @@ List of active NixOS maintainers.
     github = "nicbk";
     githubId = 77309427;
     name = "Nicolás Kennedy";
-    keys = [{fingerprint = "7BC1 77D9 C222 B1DC FB2F  0484 C061 089E FEBF 7A35";}];
+    keys = [ { fingerprint = "7BC1 77D9 C222 B1DC FB2F  0484 C061 089E FEBF 7A35"; } ];
   };
   nicegamer7 = {
     name = "Kermina Awad";
@@ -19223,7 +19223,7 @@ List of active NixOS maintainers.
     github = "nicolas-goudry";
     githubId = 8753998;
     name = "Nicolas Goudry";
-    keys = [{fingerprint = "21B6 A59A 4E89 0B1B 83E3 0CDB 01C8 8C03 5450 9AA9";}];
+    keys = [ { fingerprint = "21B6 A59A 4E89 0B1B 83E3 0CDB 01C8 8C03 5450 9AA9"; } ];
   };
   nicomem = {
     email = "nix@nicomem.com";
@@ -19236,7 +19236,7 @@ List of active NixOS maintainers.
     github = "nicoonoclaste";
     githubId = 1155801;
     name = "nicoo";
-    keys = [{fingerprint = "E44E 9EA5 4B8E 256A FB73 49D3 EC9D 3708 72BC 7A8C";}];
+    keys = [ { fingerprint = "E44E 9EA5 4B8E 256A FB73 49D3 EC9D 3708 72BC 7A8C"; } ];
   };
   nidabdella = {
     name = "Mohamed Nidabdella";
@@ -19249,7 +19249,7 @@ List of active NixOS maintainers.
     github = "meithecatte";
     githubId = 23580910;
     name = "Jakub Kądziołka";
-    keys = [{fingerprint = "E576 BFB2 CF6E B13D F571  33B9 E315 A758 4613 1564";}];
+    keys = [ { fingerprint = "E576 BFB2 CF6E B13D F571  33B9 E315 A758 4613 1564"; } ];
   };
   nielsegberts = {
     email = "nix@nielsegberts.nl";
@@ -19273,7 +19273,7 @@ List of active NixOS maintainers.
     email = "niklas.2.halonen@aalto.fi";
     github = "xhalo32";
     githubId = 15152190;
-    keys = [{fingerprint = "AF3B 80CD A027 245B 51FC  6D9B E83A 373D A5AF 5068";}];
+    keys = [ { fingerprint = "AF3B 80CD A027 245B 51FC  6D9B E83A 373D A5AF 5068"; } ];
     name = "Niklas Halonen";
   };
   niklaskorz = {
@@ -19288,7 +19288,7 @@ List of active NixOS maintainers.
     email = "niklas@thorild.se";
     github = "niklasthorild";
     githubId = 224864856;
-    keys = [{fingerprint = "D116 2896 7DD7 4341 DF3C  AB2D 285C 222F EC9C 0336";}];
+    keys = [ { fingerprint = "D116 2896 7DD7 4341 DF3C  AB2D 285C 222F EC9C 0336"; } ];
   };
   NiklasVousten = {
     name = "Niklas Vousten";
@@ -19301,7 +19301,7 @@ List of active NixOS maintainers.
     email = "mail@nikolaiser.com";
     githubId = 5569482;
     github = "nikolaiser";
-    keys = [{fingerprint = "FF23 8141 F4E9 1896 6162  F0CD 980B 9E9C 5686 F13A";}];
+    keys = [ { fingerprint = "FF23 8141 F4E9 1896 6162  F0CD 980B 9E9C 5686 F13A"; } ];
   };
   nikolaizombie1 = {
     name = "Fabio J. Matos Nieves";
@@ -19357,7 +19357,7 @@ List of active NixOS maintainers.
     github = "nim65s";
     githubId = 131929;
     name = "Guilhem Saurel";
-    keys = [{fingerprint = "9B1A 7906 5D2F 2B80 6C8A  5A1C 7D2A CDAF 4653 CF28";}];
+    keys = [ { fingerprint = "9B1A 7906 5D2F 2B80 6C8A  5A1C 7D2A CDAF 4653 CF28"; } ];
   };
   nindouja = {
     email = "nindouja@proton.me";
@@ -19425,7 +19425,7 @@ List of active NixOS maintainers.
     github = "nixbitcoin";
     githubId = 45737139;
     name = "nixbitcoindev";
-    keys = [{fingerprint = "577A 3452 7F3E 2A85 E80F  E164 DD11 F9AD 5308 B3BA";}];
+    keys = [ { fingerprint = "577A 3452 7F3E 2A85 E80F  E164 DD11 F9AD 5308 B3BA"; } ];
   };
   nixy = {
     email = "nixy@nixy.moe";
@@ -19444,7 +19444,7 @@ List of active NixOS maintainers.
     email = "n@nk.je";
     github = "NKJe";
     githubId = 1102306;
-    keys = [{fingerprint = "B956 C6A4 22AF 86A0 8F77  A8CA DE3B ADFE CD31 A89D";}];
+    keys = [ { fingerprint = "B956 C6A4 22AF 86A0 8F77  A8CA DE3B ADFE CD31 A89D"; } ];
   };
   nkpvk = {
     email = "niko.pavlinek@gmail.com";
@@ -19520,7 +19520,7 @@ List of active NixOS maintainers.
     github = "noiioiu";
     githubId = 151288161;
     name = "noiioiu";
-    keys = [{fingerprint = "99CC 06D6 1456 3689 CE75  58F3 BF51 F00D 0748 2A89";}];
+    keys = [ { fingerprint = "99CC 06D6 1456 3689 CE75  58F3 BF51 F00D 0748 2A89"; } ];
   };
   noisersup = {
     email = "patryk@kwiatek.xyz";
@@ -19614,7 +19614,7 @@ List of active NixOS maintainers.
     email = "424c414e4b@gmail.com";
     github = "Notarin";
     githubId = 25104390;
-    keys = [{fingerprint = "4E15 9433 48D9 7BA7 E8B8  B0FF C38F D346 AE36 36FB";}];
+    keys = [ { fingerprint = "4E15 9433 48D9 7BA7 E8B8  B0FF C38F D346 AE36 36FB"; } ];
     matrix = "@notarin:matrix.squishcat.net";
   };
   NotAShelf = {
@@ -19629,14 +19629,14 @@ List of active NixOS maintainers.
     email = "bandali@gnu.org";
     github = "bandali";
     githubId = 1254858;
-    keys = [{fingerprint = "BE62 7373 8E61 6D6D 1B3A  08E8 A21A 0202 4881 6103";}];
+    keys = [ { fingerprint = "BE62 7373 8E61 6D6D 1B3A  08E8 A21A 0202 4881 6103"; } ];
   };
   notohh = {
     email = "contact@notohh.dev";
     github = "notohh";
     githubId = 31116143;
     name = "notohh";
-    keys = [{fingerprint = "C3CB 3B31 AF3F 986C 39E0  BE5B BD47 506D 475E E86D";}];
+    keys = [ { fingerprint = "C3CB 3B31 AF3F 986C 39E0  BE5B BD47 506D 475E E86D"; } ];
   };
   notthebee = {
     email = "moe@notthebe.ee";
@@ -19766,7 +19766,7 @@ List of active NixOS maintainers.
     githubId = 25458915;
     name = "Viktor Titov";
     keys = [
-      {fingerprint = "7CE2 4C42 942D 58EA 99F6  F00A A47E 7374 3EF6 FCC4";}
+      { fingerprint = "7CE2 4C42 942D 58EA 99F6  F00A A47E 7374 3EF6 FCC4"; }
     ];
   };
   nullcube = {
@@ -19807,11 +19807,11 @@ List of active NixOS maintainers.
     githubId = 369111;
     keys = [
       # >=2025, stays in one place
-      {fingerprint = "FD28 F9C9 81C5 D78E 56E8  8311 5C3E B94D 198F 1491";}
+      { fingerprint = "FD28 F9C9 81C5 D78E 56E8  8311 5C3E B94D 198F 1491"; }
       # >=2025, travels with me
-      {fingerprint = "C48F 475F 30A9 B192 3213  D5D5 C6E2 4809 77B2 F2F4";}
+      { fingerprint = "C48F 475F 30A9 B192 3213  D5D5 C6E2 4809 77B2 F2F4"; }
       # <=2024
-      {fingerprint = "190B DA97 F616 DE35 6899  ED17 F819 F1AF 2FC1 C1FF";}
+      { fingerprint = "190B DA97 F616 DE35 6899  ED17 F819 F1AF 2FC1 C1FF"; }
     ];
   };
   numkem = {
@@ -19857,7 +19857,7 @@ List of active NixOS maintainers.
     github = "nyadiia";
     githubId = 43252360;
     name = "Nadia";
-    keys = [{fingerprint = "6B51 E324 238A F455 2381  313A 9254 1B0C D2A9 3AD8";}];
+    keys = [ { fingerprint = "6B51 E324 238A F455 2381  313A 9254 1B0C D2A9 3AD8"; } ];
   };
   nyanloutre = {
     email = "paul@nyanlout.re";
@@ -19888,7 +19888,7 @@ List of active NixOS maintainers.
     github = "nydragon";
     email = "nix@ccnlc.eu";
     githubId = 56591727;
-    keys = [{fingerprint = "25FF 8464 F062 7EC0 0129 6A43 14AA 30A8 65EA 1209";}];
+    keys = [ { fingerprint = "25FF 8464 F062 7EC0 0129 6A43 14AA 30A8 65EA 1209"; } ];
   };
   nyukuru = {
     name = "nyukuru";
@@ -19908,7 +19908,7 @@ List of active NixOS maintainers.
     githubId = 7851175;
     name = "nzbr";
     matrix = "@nzbr:nzbr.de";
-    keys = [{fingerprint = "BF3A 3EE6 3144 2C5F C9FB  39A7 6C78 B50B 97A4 2F8A";}];
+    keys = [ { fingerprint = "BF3A 3EE6 3144 2C5F C9FB  39A7 6C78 B50B 97A4 2F8A"; } ];
   };
   nzhang-zh = {
     email = "n.zhang.hp.au@gmail.com";
@@ -19939,7 +19939,7 @@ List of active NixOS maintainers.
     email = "dev@ob7.us";
     github = "ob7";
     githubId = 6877929;
-    keys = [{fingerprint = "5C1C 0251 FA85 8C62 0E96  7AC5 2766 5625 0571 34E4";}];
+    keys = [ { fingerprint = "5C1C 0251 FA85 8C62 0E96  7AC5 2766 5625 0571 34E4"; } ];
   };
   obadz = {
     email = "obadz-nixos@obadz.com";
@@ -19965,7 +19965,7 @@ List of active NixOS maintainers.
     github = "obfusk";
     githubId = 1260687;
     name = "FC Stegerman";
-    keys = [{fingerprint = "D5E4 A51D F8D2 55B9 FAC6  A9BB 2F96 07F0 9B36 0F2D";}];
+    keys = [ { fingerprint = "D5E4 A51D F8D2 55B9 FAC6  A9BB 2F96 07F0 9B36 0F2D"; } ];
   };
   obreitwi = {
     email = "oliver@breitwieser.eu";
@@ -19984,7 +19984,7 @@ List of active NixOS maintainers.
     github = "ocfox";
     githubId = 47410251;
     name = "ocfox";
-    keys = [{fingerprint = "939E F8A5 CED8 7F50 5BB5  B2D0 24BC 2738 5F70 234F";}];
+    keys = [ { fingerprint = "939E F8A5 CED8 7F50 5BB5  B2D0 24BC 2738 5F70 234F"; } ];
   };
   octodi = {
     name = "octodi";
@@ -20005,7 +20005,7 @@ List of active NixOS maintainers.
     github = "oddlama";
     githubId = 31919558;
     name = "oddlama";
-    keys = [{fingerprint = "680A A614 E988 DE3E 84E0  DEFA 503F 6C06 8410 4B0A";}];
+    keys = [ { fingerprint = "680A A614 E988 DE3E 84E0  DEFA 503F 6C06 8410 4B0A"; } ];
   };
   odi = {
     email = "oliver.dunkl@gmail.com";
@@ -20046,7 +20046,7 @@ List of active NixOS maintainers.
     github = "ohheyrj";
     name = "ohheyrj";
     githubId = 5339261;
-    keys = [{fingerprint = "4258 3FE7 12E9 6071 E84D  53C7 6E1D A270 0B72 746D";}];
+    keys = [ { fingerprint = "4258 3FE7 12E9 6071 E84D  53C7 6E1D A270 0B72 746D"; } ];
   };
   oidro = {
     github = "oidro";
@@ -20189,7 +20189,7 @@ List of active NixOS maintainers.
     email = "dev@onemoresuza.com";
     github = "onemoresuza";
     githubId = 106456302;
-    keys = [{fingerprint = "6FD3 7E64 11C5 C659 2F34  EDBC 4352 D15F B177 F2A8";}];
+    keys = [ { fingerprint = "6FD3 7E64 11C5 C659 2F34  EDBC 4352 D15F B177 F2A8"; } ];
   };
   onixie = {
     email = "onixie@gmail.com";
@@ -20221,7 +20221,7 @@ List of active NixOS maintainers.
     github = "make-42";
     githubId = 17462236;
     matrix = "@ontake:matrix.ontake.dev";
-    keys = [{fingerprint = "36BC 916D DD4E B1EE EE82 4BBF DC95 900F 6DA7 9992";}];
+    keys = [ { fingerprint = "36BC 916D DD4E B1EE EE82 4BBF DC95 900F 6DA7 9992"; } ];
   };
   onthestairs = {
     email = "austinplatt@gmail.com";
@@ -20246,7 +20246,7 @@ List of active NixOS maintainers.
     email = "oliverwilkes2006@icloud.com";
     github = "ooliver1";
     githubId = 34910574;
-    keys = [{fingerprint = "D055 8A23 3947 B7A0 F966  B07F 0B41 0348 9833 7273";}];
+    keys = [ { fingerprint = "D055 8A23 3947 B7A0 F966  B07F 0B41 0348 9833 7273"; } ];
   };
   Oops418 = {
     email = "oooopsxxx@gmail.com";
@@ -20283,7 +20283,7 @@ List of active NixOS maintainers.
     github = "orhun";
     githubId = 24392180;
     name = "Orhun Parmaksız";
-    keys = [{fingerprint = "165E 0FF7 C48C 226E 1EC3 63A7 F834 2482 4B3E 4B90";}];
+    keys = [ { fingerprint = "165E 0FF7 C48C 226E 1EC3 63A7 F834 2482 4B3E 4B90"; } ];
   };
   orichter = {
     email = "richter-oliver@gmx.net";
@@ -20313,7 +20313,7 @@ List of active NixOS maintainers.
     github = "orzklv";
     githubId = 54666588;
     name = "Sokhibjon Orzikulov";
-    keys = [{fingerprint = "00D2 7BC6 8707 0683 FBB9  137C 3C35 D3AF 0DA1 D6A8";}];
+    keys = [ { fingerprint = "00D2 7BC6 8707 0683 FBB9  137C 3C35 D3AF 0DA1 D6A8"; } ];
   };
   osbm = {
     email = "osmanfbayram@gmail.com";
@@ -20350,7 +20350,7 @@ List of active NixOS maintainers.
     github = "ostrolucky";
     githubId = 496233;
     name = "Gabriel Ostrolucký";
-    keys = [{fingerprint = "6611 22A7 B778 6E4A E99A  9D6E C79A D015 19EF B134";}];
+    keys = [ { fingerprint = "6611 22A7 B778 6E4A E99A  9D6E C79A D015 19EF B134"; } ];
   };
   otavio = {
     email = "otavio.salvador@ossystems.com.br";
@@ -20394,14 +20394,14 @@ List of active NixOS maintainers.
     matrix = "@outfoxxed:outfoxxed.me";
     github = "outfoxxed";
     githubId = 83010835;
-    keys = [{fingerprint = "0181 FF89 4F34 7FCC EB06  5710 4C88 A185 FB89 301E";}];
+    keys = [ { fingerprint = "0181 FF89 4F34 7FCC EB06  5710 4C88 A185 FB89 301E"; } ];
   };
   overloader = {
     name = "Overloader";
     github = "Overloader6";
     githubId = 22007229;
     email = "overloader@tutanota.com";
-    keys = [{fingerprint = "B96E 6D41 E47B 042C 64A2  1D9A 8B17 537A AF09 AF18";}];
+    keys = [ { fingerprint = "B96E 6D41 E47B 042C 64A2  1D9A 8B17 537A AF09 AF18"; } ];
   };
   ovlach = {
     email = "ondrej@vlach.xyz";
@@ -20420,28 +20420,28 @@ List of active NixOS maintainers.
     github = "oxalica";
     githubId = 14816024;
     name = "oxalica";
-    keys = [{fingerprint = "F90F FD6D 585C 2BA1 F13D  E8A9 7571 654C F88E 31C2";}];
+    keys = [ { fingerprint = "F90F FD6D 585C 2BA1 F13D  E8A9 7571 654C F88E 31C2"; } ];
   };
   oxapentane = {
     email = "blame@oxapentane.com";
     github = "gshipunov";
     githubId = 1297357;
     name = "Grigory Shipunov";
-    keys = [{fingerprint = "DD09 98E6 CDF2 9453 7FC6  04F9 91FA 5E5B F9AA 901C";}];
+    keys = [ { fingerprint = "DD09 98E6 CDF2 9453 7FC6  04F9 91FA 5E5B F9AA 901C"; } ];
   };
   oxij = {
     email = "oxij@oxij.org";
     github = "oxij";
     githubId = 391919;
     name = "Jan Malakhovski";
-    keys = [{fingerprint = "514B B966 B46E 3565 0508  86E8 0E6C A66E 5C55 7AA8";}];
+    keys = [ { fingerprint = "514B B966 B46E 3565 0508  86E8 0E6C A66E 5C55 7AA8"; } ];
   };
   oxzi = {
     email = "post@0x21.biz";
     github = "oxzi";
     githubId = 8402811;
     name = "Alvar Penning";
-    keys = [{fingerprint = "EB14 4E67 E57D 27E2 B5A4  CD8C F32A 4563 7FA2 5E31";}];
+    keys = [ { fingerprint = "EB14 4E67 E57D 27E2 B5A4  CD8C F32A 4563 7FA2 5E31"; } ];
   };
   oynqr = {
     email = "pd-nixpkgs@3b.pm";
@@ -20515,7 +20515,7 @@ List of active NixOS maintainers.
     github = "your-github-username";
     githubId = 19557376;
     name = "Kyler Clay";
-    keys = [{fingerprint = "784B 3623 94E7 8F11 0B9D AE0F 56FD CFA6 2A93 B51E";}];
+    keys = [ { fingerprint = "784B 3623 94E7 8F11 0B9D AE0F 56FD CFA6 2A93 B51E"; } ];
   };
   paholg = {
     email = "paho@paholg.com";
@@ -20565,7 +20565,7 @@ List of active NixOS maintainers.
     matrix = "@panchoh:matrix.org";
     github = "panchoh";
     githubId = 471059;
-    keys = [{fingerprint = "4430 F502 8B19 FAF4 A40E  C4E8 11E0 447D 4ABB A7D0";}];
+    keys = [ { fingerprint = "4430 F502 8B19 FAF4 A40E  C4E8 11E0 447D 4ABB A7D0"; } ];
   };
   panda2134 = {
     email = "me+nixpkgs@panda2134.site";
@@ -20696,14 +20696,14 @@ List of active NixOS maintainers.
     github = "PatrickDaG";
     githubId = 58092422;
     name = "Patrick";
-    keys = [{fingerprint = "5E4C 3D74 80C2 35FE 2F0B  D23F 7DD6 A72E C899 617D";}];
+    keys = [ { fingerprint = "5E4C 3D74 80C2 35FE 2F0B  D23F 7DD6 A72E C899 617D"; } ];
   };
   patryk27 = {
     email = "pwychowaniec@pm.me";
     github = "Patryk27";
     githubId = 3395477;
     name = "Patryk Wychowaniec";
-    keys = [{fingerprint = "196A BFEC 6A1D D1EC 7594  F8D1 F625 47D0 75E0 9767";}];
+    keys = [ { fingerprint = "196A BFEC 6A1D D1EC 7594  F8D1 F625 47D0 75E0 9767"; } ];
   };
   patryk4815 = {
     email = "patryk.sondej@gmail.com";
@@ -20728,7 +20728,7 @@ List of active NixOS maintainers.
     email = "paul.grandperrin@gmail.com";
     github = "PaulGrandperrin";
     githubId = 1748936;
-    keys = [{fingerprint = "FEDA B009 17FA A574 F536 ED52 4AB1 3530 3377 4DA3";}];
+    keys = [ { fingerprint = "FEDA B009 17FA A574 F536 ED52 4AB1 3530 3377 4DA3"; } ];
   };
   paulsmith = {
     email = "paulsmith@pobox.com";
@@ -20771,7 +20771,7 @@ List of active NixOS maintainers.
     github = "pbek";
     githubId = 1798101;
     name = "Patrizio Bekerle";
-    keys = [{fingerprint = "E005 48D5 D6AC 812C AAD2  AFFA 9C42 B05E 5913 60DC";}];
+    keys = [ { fingerprint = "E005 48D5 D6AC 812C AAD2  AFFA 9C42 B05E 5913 60DC"; } ];
   };
   pbeucher = {
     email = "pierre@crafteo.io";
@@ -20868,14 +20868,14 @@ List of active NixOS maintainers.
     github = "cyclic-pentane";
     githubId = 74795488;
     name = "pentane";
-    keys = [{fingerprint = "4231 75F6 8360 68C8 2ACB AEDA 63F4 EC2F FE55 0874";}];
+    keys = [ { fingerprint = "4231 75F6 8360 68C8 2ACB AEDA 63F4 EC2F FE55 0874"; } ];
   };
   PerchunPak = {
     name = "Perchun Pak";
     email = "nixpkgs@perchun.it";
     github = "PerchunPak";
     githubId = 68118654;
-    keys = [{fingerprint = "BBB5 1142 959D 8549 A3D2  F6C5 313F 67D1 EAB7 70F9";}];
+    keys = [ { fingerprint = "BBB5 1142 959D 8549 A3D2  F6C5 313F 67D1 EAB7 70F9"; } ];
   };
   peret = {
     name = "Peter Retzlaff";
@@ -20922,7 +20922,7 @@ List of active NixOS maintainers.
     github = "peterwilli";
     githubId = 1212814;
     name = "Peter Willemsen";
-    keys = [{fingerprint = "A37F D403 88E2 D026 B9F6  9617 5C9D D4BF B96A 28F0";}];
+    keys = [ { fingerprint = "A37F D403 88E2 D026 B9F6  9617 5C9D D4BF B96A 28F0"; } ];
   };
   peti = {
     email = "simons@cryp.to";
@@ -20941,7 +20941,7 @@ List of active NixOS maintainers.
     github = "petrkozorezov";
     githubId = 645017;
     name = "Petr Kozorezov";
-    keys = [{fingerprint = "7F1A 353D 3D6D 9CEF 63A9  B5C6 699F 32D5 9999 7C90";}];
+    keys = [ { fingerprint = "7F1A 353D 3D6D 9CEF 63A9  B5C6 699F 32D5 9999 7C90"; } ];
   };
   petrosagg = {
     email = "petrosagg@gmail.com";
@@ -20967,7 +20967,7 @@ List of active NixOS maintainers.
     matrix = "@phaer:matrix.org";
     github = "phaer";
     githubId = 101753;
-    keys = [{fingerprint = "5D69 CF04 B7BC 2BC1 A567  9267 00BC F29B 3208 0700";}];
+    keys = [ { fingerprint = "5D69 CF04 B7BC 2BC1 A567  9267 00BC F29B 3208 0700"; } ];
   };
   phanirithvij = {
     name = "Phani Rithvij";
@@ -20982,7 +20982,7 @@ List of active NixOS maintainers.
 
     github = "leolavaur";
     githubId = 82591009;
-    keys = [{fingerprint = "7756 E88F 3C6A 47A5 C5F0  CDFB AB54 6777 F93E 20BF";}];
+    keys = [ { fingerprint = "7756 E88F 3C6A 47A5 C5F0  CDFB AB54 6777 F93E 20BF"; } ];
   };
   phdyellow = {
     name = "Phil Dyer";
@@ -20996,7 +20996,7 @@ List of active NixOS maintainers.
 
     github = "phfroidmont";
     githubId = 8150907;
-    keys = [{fingerprint = "3AC6 F170 F011 33CE 393B  CD94 BE94 8AFD 7E78 73BE";}];
+    keys = [ { fingerprint = "3AC6 F170 F011 33CE 393B  CD94 BE94 8AFD 7E78 73BE"; } ];
   };
   phijor = {
     name = "Philipp Joram";
@@ -21015,7 +21015,7 @@ List of active NixOS maintainers.
     matrix = "@phil8o:matrix.org";
     github = "philclifford";
     githubId = 8797027;
-    keys = [{fingerprint = "FC15 E59F 0CFA 9329 101B  71D9 92F7 A790 E9BA F1F7";}];
+    keys = [ { fingerprint = "FC15 E59F 0CFA 9329 101B  71D9 92F7 A790 E9BA F1F7"; } ];
     name = "Phil Clifford";
   };
   phile314 = {
@@ -21029,7 +21029,7 @@ List of active NixOS maintainers.
     name = "Philip de Bruin";
     github = "PhiliPdB";
     githubId = 7051056;
-    keys = [{fingerprint = "01AE 5EC2 39D9 CE4B DDB0  166A 4EC5 5FB7 07DC 24C4";}];
+    keys = [ { fingerprint = "01AE 5EC2 39D9 CE4B DDB0  166A 4EC5 5FB7 07DC 24C4"; } ];
   };
   Philipp-M = {
     email = "philipp@mildenberger.me";
@@ -21193,14 +21193,14 @@ List of active NixOS maintainers.
     github = "pingiun";
     githubId = 1576660;
     name = "Jelle Besseling";
-    keys = [{fingerprint = "A3A3 65AE 16ED A7A0 C29C  88F1 9712 452E 8BE3 372E";}];
+    keys = [ { fingerprint = "A3A3 65AE 16ED A7A0 C29C  88F1 9712 452E 8BE3 372E"; } ];
   };
   pinpox = {
     email = "mail@pablo.tools";
     github = "pinpox";
     githubId = 1719781;
     name = "Pablo Ovelleiro Corral";
-    keys = [{fingerprint = "D03B 218C AE77 1F77 D7F9  20D9 823A 6154 4264 08D3";}];
+    keys = [ { fingerprint = "D03B 218C AE77 1F77 D7F9  20D9 823A 6154 4264 08D3"; } ];
   };
   piotrkwiecinski = {
     email = "piokwiecinski+nixpkgs@gmail.com";
@@ -21309,7 +21309,7 @@ List of active NixOS maintainers.
     email = "labadens.pierre+nixpkgs@gmail.com";
     github = "plabadens";
     githubId = 4303706;
-    keys = [{fingerprint = "B00F E582 FD3F 0732 EA48  3937 F558 14E4 D687 4375";}];
+    keys = [ { fingerprint = "B00F E582 FD3F 0732 EA48  3937 F558 14E4 D687 4375"; } ];
   };
   pladypus = {
     name = "Peter Loftus";
@@ -21390,7 +21390,7 @@ List of active NixOS maintainers.
     github = "pmenke-de";
     githubId = 898922;
     name = "Philipp Menke";
-    keys = [{fingerprint = "ED54 5EFD 64B6 B5AA EC61 8C16 EB7F 2D4C CBE2 3B69";}];
+    keys = [ { fingerprint = "ED54 5EFD 64B6 B5AA EC61 8C16 EB7F 2D4C CBE2 3B69"; } ];
   };
   pmeunier = {
     email = "pierre-etienne.meunier@inria.fr";
@@ -21410,7 +21410,7 @@ List of active NixOS maintainers.
     name = "Philip White";
     github = "philipmw";
     githubId = 1379645;
-    keys = [{fingerprint = "9AB0 6C94 C3D1 F9D0 B9D9  A832 BC54 6FB3 B16C 8B0B";}];
+    keys = [ { fingerprint = "9AB0 6C94 C3D1 F9D0 B9D9  A832 BC54 6FB3 B16C 8B0B"; } ];
   };
   pmy = {
     email = "pmy@xqzp.net";
@@ -21447,7 +21447,7 @@ List of active NixOS maintainers.
     github = "pnotequalnp";
     githubId = 46154511;
     name = "Kevin Mullins";
-    keys = [{fingerprint = "2CD2 B030 BD22 32EF DF5A  008A 3618 20A4 5DB4 1E9A";}];
+    keys = [ { fingerprint = "2CD2 B030 BD22 32EF DF5A  008A 3618 20A4 5DB4 1E9A"; } ];
   };
   podium868909 = {
     email = "89096245@proton.me";
@@ -21561,7 +21561,7 @@ List of active NixOS maintainers.
     github = "poscat0x04";
     githubId = 53291983;
     name = "Poscat Tarski";
-    keys = [{fingerprint = "48AD DE10 F27B AFB4 7BB0  CCAF 2D25 95A0 0D08 ACE0";}];
+    keys = [ { fingerprint = "48AD DE10 F27B AFB4 7BB0  CCAF 2D25 95A0 0D08 ACE0"; } ];
   };
   posch = {
     email = "tp@fonz.de";
@@ -21579,7 +21579,7 @@ List of active NixOS maintainers.
     github = "pouya-abbassi";
     githubId = 8519318;
     name = "Pouya Abbasi";
-    keys = [{fingerprint = "8CC7 EB15 3563 4205 E9C2  AAD9 AF5A 5A4A D4FD 8797";}];
+    keys = [ { fingerprint = "8CC7 EB15 3563 4205 E9C2  AAD9 AF5A 5A4A D4FD 8797"; } ];
   };
   poweredbypie = {
     name = "poweredbypie";
@@ -21622,7 +21622,7 @@ List of active NixOS maintainers.
     github = "pradyuman";
     githubId = 9904569;
     name = "Pradyuman Vig";
-    keys = [{fingerprint = "240B 57DE 4271 2480 7CE3  EAC8 4F74 D536 1C4C A31E";}];
+    keys = [ { fingerprint = "240B 57DE 4271 2480 7CE3  EAC8 4F74 D536 1C4C A31E"; } ];
   };
   preisschild = {
     email = "florian@florianstroeger.com";
@@ -21636,7 +21636,7 @@ List of active NixOS maintainers.
     matrix = "@presto8:matrix.org";
     github = "presto8";
     githubId = 246631;
-    keys = [{fingerprint = "3E46 7EF1 54AA A1D0 C7DF  A694 E45C B17F 1940 CA52";}];
+    keys = [ { fingerprint = "3E46 7EF1 54AA A1D0 C7DF  A694 E45C B17F 1940 CA52"; } ];
   };
   priegger = {
     email = "philipp@riegger.name";
@@ -21668,7 +21668,7 @@ List of active NixOS maintainers.
     matrix = "@princemachiavelli:matrix.org";
     github = "Princemachiavelli";
     githubId = 2730968;
-    keys = [{fingerprint = "DD54 130B ABEC B65C 1F6B  2A38 8312 4F97 A318 EA18";}];
+    keys = [ { fingerprint = "DD54 130B ABEC B65C 1F6B  2A38 8312 4F97 A318 EA18"; } ];
   };
   prit342 = {
     email = "prithak342@gmail.com";
@@ -21717,8 +21717,8 @@ List of active NixOS maintainers.
     githubId = 7693005;
     name = "Petr Portnov";
     keys = [
-      {fingerprint = "884B 08D2 8DFF 6209 1857  C1C7 7E8F C8F7 D1BB 84A3";}
-      {fingerprint = "AA96 35AA F392 52BF 0E60  825E 1192 2217 F828 8484";}
+      { fingerprint = "884B 08D2 8DFF 6209 1857  C1C7 7E8F C8F7 D1BB 84A3"; }
+      { fingerprint = "AA96 35AA F392 52BF 0E60  825E 1192 2217 F828 8484"; }
     ];
   };
   progval = {
@@ -21731,7 +21731,7 @@ List of active NixOS maintainers.
     name = "ProjectInitiative";
     github = "ProjectInitiative";
     githubId = 6314611;
-    keys = [{fingerprint = "EEC7 53FC EAAA FD9E 4DC0  9BB5 CAEB 4185 C226 D76B";}];
+    keys = [ { fingerprint = "EEC7 53FC EAAA FD9E 4DC0  9BB5 CAEB 4185 C226 D76B"; } ];
   };
   prominentretail = {
     email = "me@jakepark.me";
@@ -21785,7 +21785,7 @@ List of active NixOS maintainers.
     github = "prrlvr";
     githubId = 33699501;
     name = "Pierre-Olivier Rey";
-    keys = [{fingerprint = "40A0 78FD 297B 0AC1 E6D8  A119 4D38 49D9 9555 1307";}];
+    keys = [ { fingerprint = "40A0 78FD 297B 0AC1 E6D8  A119 4D38 49D9 9555 1307"; } ];
   };
   prtzl = {
     email = "matej.blagsic@protonmail.com";
@@ -21798,7 +21798,7 @@ List of active NixOS maintainers.
     github = "prusnak";
     githubId = 42201;
     name = "Pavol Rusnak";
-    keys = [{fingerprint = "86E6 792F C27B FD47 8860  C110 91F3 B339 B9A0 2A3D";}];
+    keys = [ { fingerprint = "86E6 792F C27B FD47 8860  C110 91F3 B339 B9A0 2A3D"; } ];
   };
   psanford = {
     email = "psanford@sanford.io";
@@ -21812,7 +21812,7 @@ List of active NixOS maintainers.
     githubId = 37886;
     name = "Philipp Schmitt";
     matrix = "@pschmitt:one.ems.host";
-    keys = [{fingerprint = "9FBF 2ABF FB37 F7F3 F502  44E5 DC43 9C47 EACB 17F9";}];
+    keys = [ { fingerprint = "9FBF 2ABF FB37 F7F3 F502  44E5 DC43 9C47 EACB 17F9"; } ];
   };
   pseudocc = {
     email = "pseudoc@163.com";
@@ -21944,7 +21944,7 @@ List of active NixOS maintainers.
   pwnwriter = {
     name = "Nabeen Tiwaree";
     email = "hi@pwnwriter.me";
-    keys = [{fingerprint = "C153 DE7C 0A0D 432E F033  2B0B A524 11EC 5582 DE3A";}];
+    keys = [ { fingerprint = "C153 DE7C 0A0D 432E F033  2B0B A524 11EC 5582 DE3A"; } ];
     github = "pwnwriter";
     githubId = 90331517;
   };
@@ -21972,7 +21972,7 @@ List of active NixOS maintainers.
     matrix = "@pyrox:pyrox.dev";
     github = "pyrox0";
     githubId = 35778371;
-    keys = [{fingerprint = "4CA9 72FB ADC8 1416 0F10  3138 FE1D 8A7D 620C 611F";}];
+    keys = [ { fingerprint = "4CA9 72FB ADC8 1416 0F10  3138 FE1D 8A7D 620C 611F"; } ];
   };
   pyxels = {
     email = "pyxels.dev@gmail.com";
@@ -22009,7 +22009,7 @@ List of active NixOS maintainers.
     email = "aaron@bolddaemon.com";
     github = "qbit";
     githubId = 68368;
-    keys = [{fingerprint = "3586 3350 BFEA C101 DB1A 4AF0 1F81 112D 62A9 ADCE";}];
+    keys = [ { fingerprint = "3586 3350 BFEA C101 DB1A 4AF0 1F81 112D 62A9 ADCE"; } ];
   };
   qdlmcfresh = {
     name = "Philipp Urlbauer";
@@ -22022,7 +22022,7 @@ List of active NixOS maintainers.
     email = "development@qf0xb.de";
     github = "QF0xB";
     githubId = 37348361;
-    keys = [{fingerprint = "9036 0B7D B6B7 8B75 E901  3D11 3FF8 C23C 46F2 CC90";}];
+    keys = [ { fingerprint = "9036 0B7D B6B7 8B75 E901  3D11 3FF8 C23C 46F2 CC90"; } ];
   };
   qjoly = {
     email = "github@une-pause-cafe.fr";
@@ -22102,7 +22102,7 @@ List of active NixOS maintainers.
     github = "quentinmit";
     githubId = 115761;
     name = "Quentin Smith";
-    keys = [{fingerprint = "1C71 A066 5400 AACD 142E  B1A0 04EE 05A8 FCEF B697";}];
+    keys = [ { fingerprint = "1C71 A066 5400 AACD 142E  B1A0 04EE 05A8 FCEF B697"; } ];
   };
   quentin-m = {
     email = "me+nix@quentin-machu.fr";
@@ -22156,7 +22156,7 @@ List of active NixOS maintainers.
     github = "qweered";
     githubId = 41731334;
     name = "Aliaksandr Samatyia";
-    keys = [{fingerprint = "4D3C 1993 340D 0ACE F6AF  1903 CACB 28BA 93CE 71A2";}];
+    keys = [ { fingerprint = "4D3C 1993 340D 0ACE F6AF  1903 CACB 28BA 93CE 71A2"; } ];
   };
   qxrein = {
     email = "mnv07@proton.me";
@@ -22170,7 +22170,7 @@ List of active NixOS maintainers.
     githubId = 2768870;
     name = "Alyssa Ross";
     matrix = "@qyliss:fairydust.space";
-    keys = [{fingerprint = "7573 56D7 79BB B888 773E  415E 736C CDF9 EF51 BD97";}];
+    keys = [ { fingerprint = "7573 56D7 79BB B888 773E  415E 736C CDF9 EF51 BD97"; } ];
   };
   qyriad = {
     email = "qyriad@qyriad.me";
@@ -22201,7 +22201,7 @@ List of active NixOS maintainers.
     github = "r17x";
     githubId = 16365952;
     name = "Rin";
-    keys = [{fingerprint = "476A F55D 6378 F878 0709  848A 18F9 F516 1CC0 576C";}];
+    keys = [ { fingerprint = "476A F55D 6378 F878 0709  848A 18F9 F516 1CC0 576C"; } ];
   };
   r3dl3g = {
     email = "redleg@rothfuss-web.de";
@@ -22219,7 +22219,7 @@ List of active NixOS maintainers.
     email = "raven6107@gmail.com";
     github = "r4v3n6101";
     githubId = 30029970;
-    keys = [{fingerprint = "66AE 3F93 364C 6AB8 18F9  F35D 8D1E 0726 2DFD BD00";}];
+    keys = [ { fingerprint = "66AE 3F93 364C 6AB8 18F9  F35D 8D1E 0726 2DFD BD00"; } ];
   };
   raboof = {
     email = "arnout@bzzt.net";
@@ -22252,7 +22252,7 @@ List of active NixOS maintainers.
     email = "pr9@tuta.io";
     github = "rafa-dot-el";
     githubId = 104688305;
-    keys = [{fingerprint = "5F0B 3EAC F1F9 8155 0946 CDF5 469E 3255 A40D 2AD6";}];
+    keys = [ { fingerprint = "5F0B 3EAC F1F9 8155 0946 CDF5 469E 3255 A40D 2AD6"; } ];
   };
   rafaelgg = {
     email = "rafael.garcia.gallego@gmail.com";
@@ -22308,7 +22308,7 @@ List of active NixOS maintainers.
     github = "rake5k";
     githubId = 13007345;
     name = "Christian Harke";
-    keys = [{fingerprint = "4EBB 30F1 E89A 541A A7F2 52BE 830A 9728 6309 66F4";}];
+    keys = [ { fingerprint = "4EBB 30F1 E89A 541A A7F2 52BE 830A 9728 6309 66F4"; } ];
   };
   rakesh4g = {
     email = "rakeshgupta4u@gmail.com";
@@ -22339,7 +22339,7 @@ List of active NixOS maintainers.
     email = "nix@caseylink.com";
     github = "Ramblurr";
     githubId = 14830;
-    keys = [{fingerprint = "978C 4D08 058B A26E B97C  B518 2078 2DBC ACFA ACDA";}];
+    keys = [ { fingerprint = "978C 4D08 058B A26E B97C  B518 2078 2DBC ACFA ACDA"; } ];
   };
   ramkromberg = {
     email = "ramkromberg@mail.com";
@@ -22383,7 +22383,7 @@ List of active NixOS maintainers.
     matrix = "@rane:junkyard.systems";
     github = "digitalrane";
     githubId = 1829286;
-    keys = [{fingerprint = "EBB6 0EE1 488F D04C D922  C039 AE96 1AF5 9D40 10B5";}];
+    keys = [ { fingerprint = "EBB6 0EE1 488F D04C D922  C039 AE96 1AF5 9D40 10B5"; } ];
   };
   ranfdev = {
     email = "ranfdev@gmail.com";
@@ -22434,7 +22434,7 @@ List of active NixOS maintainers.
     github = "ratakor";
     githubId = 45130910;
     email = "ratakor@disroot.org";
-    keys = [{fingerprint = "B60F 8F80 D6CD C5D2 58CF  14C3 241B 1CBE 567B 287E";}];
+    keys = [ { fingerprint = "B60F 8F80 D6CD C5D2 58CF  14C3 241B 1CBE 567B 287E"; } ];
   };
   ratcornu = {
     email = "ratcornu+programmation@skaven.org";
@@ -22442,7 +22442,7 @@ List of active NixOS maintainers.
     githubId = 98173832;
     name = "Balthazar Patiachvili";
     matrix = "@ratcornu:skaven.org";
-    keys = [{fingerprint = "1B91 F087 3D06 1319 D3D0  7F91 FA47 BDA2 6048 9ADA";}];
+    keys = [ { fingerprint = "1B91 F087 3D06 1319 D3D0  7F91 FA47 BDA2 6048 9ADA"; } ];
   };
   ratsclub = {
     email = "victor@freire.dev.br";
@@ -22508,7 +22508,7 @@ List of active NixOS maintainers.
     name = "Rocky Breslow";
     github = "rbreslow";
     githubId = 1774125;
-    keys = [{fingerprint = "B5B7 BCA0 EE6F F31E 263A  69E3 A0D3 2ACC A38B 88ED";}];
+    keys = [ { fingerprint = "B5B7 BCA0 EE6F F31E 263A  69E3 A0D3 2ACC A38B 88ED"; } ];
   };
   rbrewer = {
     email = "rwb123@gmail.com";
@@ -22539,7 +22539,7 @@ List of active NixOS maintainers.
     github = "rconybea";
     githubId = 8570969;
     name = "Roland Conybeare";
-    keys = [{fingerprint = "bw5Cr/4ul1C2UvxopphbZbFI1i5PCSnOmPID7mJ/Ogo";}];
+    keys = [ { fingerprint = "bw5Cr/4ul1C2UvxopphbZbFI1i5PCSnOmPID7mJ/Ogo"; } ];
   };
   rdnetto = {
     email = "rdnetto@gmail.com";
@@ -22561,7 +22561,7 @@ List of active NixOS maintainers.
     githubId = 7413633;
     keys = [
       # compare with https://keybase.io/reckenrode
-      {fingerprint = "01D7 5486 3A6D 64EA AC77 0D26 FBF1 9A98 2CCE 0048";}
+      { fingerprint = "01D7 5486 3A6D 64EA AC77 0D26 FBF1 9A98 2CCE 0048"; }
     ];
   };
   redfish64 = {
@@ -22648,7 +22648,7 @@ List of active NixOS maintainers.
     githubId = 227051429;
     name = "rein";
     keys = [
-      {fingerprint = "66A8 1706 2227 9BD9 586A  CEDD 5B29 A881 3F47 65C4";}
+      { fingerprint = "66A8 1706 2227 9BD9 586A  CEDD 5B29 A881 3F47 65C4"; }
     ];
   };
   relrod = {
@@ -22685,7 +22685,7 @@ List of active NixOS maintainers.
     email = "remy@remysplace.de";
     github = "remyvv";
     githubId = 2862815;
-    keys = [{fingerprint = "1A76 F3A3 F843 2D5F D7E5  D07B 6FD8 F273 5BEB D1FC";}];
+    keys = [ { fingerprint = "1A76 F3A3 F843 2D5F D7E5  D07B 6FD8 F273 5BEB D1FC"; } ];
   };
   renatoGarcia = {
     email = "fgarcia.renato@gmail.com";
@@ -22704,14 +22704,14 @@ List of active NixOS maintainers.
     email = "is@renna.dev";
     github = "Renna42";
     githubId = 47046832;
-    keys = [{fingerprint = "7E33 7F70 6F89 4D13 D8E6  B718 9676 3FAE 10AC 74FC";}];
+    keys = [ { fingerprint = "7E33 7F70 6F89 4D13 D8E6  B718 9676 3FAE 10AC 74FC"; } ];
   };
   rennsax = {
     name = "Bojun Ren";
     email = "bj.ren.coding@outlook.com";
     github = "rennsax";
     githubId = 93167100;
-    keys = [{fingerprint = "9075 CEF8 9850 D261 6599  641A A2C9 36D5 B88C 139C";}];
+    keys = [ { fingerprint = "9075 CEF8 9850 D261 6599  641A A2C9 36D5 B88C 139C"; } ];
   };
   renpenguin = {
     email = "redpenguin777@yahoo.com";
@@ -22759,7 +22759,7 @@ List of active NixOS maintainers.
     name = "Tassilo Tanneberger";
     github = "tanneberger";
     githubId = 32239737;
-    keys = [{fingerprint = "91EB E870 1639 1323 642A  6803 B966 009D 57E6 9CC6";}];
+    keys = [ { fingerprint = "91EB E870 1639 1323 642A  6803 B966 009D 57E6 9CC6"; } ];
   };
   rexies = {
     name = "Rexiel Scarlet";
@@ -22975,8 +22975,8 @@ List of active NixOS maintainers.
     github = "rissson";
     githubId = 18313093;
     keys = [
-      {fingerprint = "8A0E 6A7C 08AB B9DE 67DE  2A13 F6FD 87B1 5C26 3EC9";}
-      {fingerprint = "C0A7 A9BB 115B C857 4D75  EA99 BBB7 A680 1DF1 E03F";}
+      { fingerprint = "8A0E 6A7C 08AB B9DE 67DE  2A13 F6FD 87B1 5C26 3EC9"; }
+      { fingerprint = "C0A7 A9BB 115B C857 4D75  EA99 BBB7 A680 1DF1 E03F"; }
     ];
   };
   ritascarlet = {
@@ -22992,7 +22992,7 @@ List of active NixOS maintainers.
     github = "ritiek";
     githubId = 20314742;
     keys = [
-      {fingerprint = "66FF 6099 7B04 845F F4C0  CB4F EB6F C9F9 FC96 4257";}
+      { fingerprint = "66FF 6099 7B04 845F F4C0  CB4F EB6F C9F9 FC96 4257"; }
     ];
   };
   rixed = {
@@ -23074,7 +23074,7 @@ List of active NixOS maintainers.
     github = "rnhmjoj";
     githubId = 2817565;
     name = "Michele Guerini Rocco";
-    keys = [{fingerprint = "92B2 904F D293 C94D C4C9  3E6B BFBA F4C9 75F7 6450";}];
+    keys = [ { fingerprint = "92B2 904F D293 C94D C4C9  3E6B BFBA F4C9 75F7 6450"; } ];
   };
   roastiek = {
     email = "r.dee.b.b@gmail.com";
@@ -23165,7 +23165,7 @@ List of active NixOS maintainers.
     email = "nix@ireas.org";
     github = "robinkrahl";
     githubId = 165115;
-    keys = [{fingerprint = "EC7E F0F9 B681 4C24 6236  3842 B755 6972 702A FD45";}];
+    keys = [ { fingerprint = "EC7E F0F9 B681 4C24 6236  3842 B755 6972 702A FD45"; } ];
     name = "Robin Krahl";
   };
   roblabla = {
@@ -23178,7 +23178,7 @@ List of active NixOS maintainers.
     email = "r@sliwi.org";
     github = "robsliwi";
     githubId = 14806293;
-    keys = [{fingerprint = "37F4 9AB8 340B AAE2 4DB8  4322 08BD 6076 8CCE 08F1";}];
+    keys = [ { fingerprint = "37F4 9AB8 340B AAE2 4DB8  4322 08BD 6076 8CCE 08F1"; } ];
     name = "Robert Sliwinski";
   };
   robwalt = {
@@ -23264,7 +23264,7 @@ List of active NixOS maintainers.
     github = "Rookeur";
     githubId = 57438432;
     name = "Adrien Langou";
-    keys = [{fingerprint = "3B8F FC41 0094 2CB4 5A2A  7DF2 5A44 DA8F 9071 91B0";}];
+    keys = [ { fingerprint = "3B8F FC41 0094 2CB4 5A2A  7DF2 5A44 DA8F 9071 91B0"; } ];
   };
   roosemberth = {
     email = "roosembert.palacios+nixpkgs@posteo.ch";
@@ -23272,13 +23272,13 @@ List of active NixOS maintainers.
     github = "roosemberth";
     githubId = 3621083;
     name = "Roosembert (Roosemberth) Palacios";
-    keys = [{fingerprint = "78D9 1871 D059 663B 6117  7532 CAAA ECE5 C224 2BB7";}];
+    keys = [ { fingerprint = "78D9 1871 D059 663B 6117  7532 CAAA ECE5 C224 2BB7"; } ];
   };
   rople380 = {
     name = "rople380";
     github = "rople380";
     githubId = 55679162;
-    keys = [{fingerprint = "1401 1B63 393D 16C1 AA9C  C521 8526 B757 4A53 6236";}];
+    keys = [ { fingerprint = "1401 1B63 393D 16C1 AA9C  C521 8526 B757 4A53 6236"; } ];
   };
   roquess = {
     name = "Steve Roques";
@@ -23316,7 +23316,7 @@ List of active NixOS maintainers.
     matrix = "@rosscomputerguy:matrix.org";
     github = "RossComputerGuy";
     githubId = 19699320;
-    keys = [{fingerprint = "FD5D F7A8 85BB 378A 0157  5356 B09C 4220 3566 9AF8";}];
+    keys = [ { fingerprint = "FD5D F7A8 85BB 378A 0157  5356 B09C 4220 3566 9AF8"; } ];
   };
   RossSmyth = {
     name = "Ross Smyth";
@@ -23395,7 +23395,7 @@ List of active NixOS maintainers.
     github = "rrbutani";
     githubId = 7833358;
     matrix = "@rbutani:matrix.org";
-    keys = [{fingerprint = "7DCA 5615 8AB2 621F 2F32  9FF4 1C7C E491 479F A273";}];
+    keys = [ { fingerprint = "7DCA 5615 8AB2 621F 2F32  9FF4 1C7C E491 479F A273"; } ];
     name = "Rahul Butani";
   };
   rrvsh = {
@@ -23408,7 +23408,7 @@ List of active NixOS maintainers.
     email = "nixos.org@seichter.de";
     github = "rseichter";
     githubId = 30873939;
-    keys = [{fingerprint = "6AE2 A847 23D5 6D98 5B34  0BC0 8E5F A470 9F69 E911";}];
+    keys = [ { fingerprint = "6AE2 A847 23D5 6D98 5B34  0BC0 8E5F A470 9F69 E911"; } ];
     name = "Ralph Seichter";
   };
   rskew = {
@@ -23544,7 +23544,7 @@ List of active NixOS maintainers.
     email = "hi@grass.show";
     github = "running-grass";
     githubId = 17241154;
-    keys = [{fingerprint = "5156 0FAB FF32 83EC BC8C  EA13 9344 3660 9397 0138";}];
+    keys = [ { fingerprint = "5156 0FAB FF32 83EC BC8C  EA13 9344 3660 9397 0138"; } ];
   };
   rushmorem = {
     email = "rushmore@webenchanter.com";
@@ -23659,7 +23659,7 @@ List of active NixOS maintainers.
     github = "ryane";
     githubId = 7346;
     name = "Ryan Eschinger";
-    keys = [{fingerprint = "E4F4 1EAB BF0F C785 06D8  62EF EF68 CF41 D42A 593D";}];
+    keys = [ { fingerprint = "E4F4 1EAB BF0F C785 06D8  62EF EF68 CF41 D42A 593D"; } ];
   };
   ryangibb = {
     email = "ryan@freumh.org";
@@ -23702,7 +23702,7 @@ List of active NixOS maintainers.
     github = "rycee";
     githubId = 798147;
     name = "Robert Helgesson";
-    keys = [{fingerprint = "36CA CF52 D098 CC0E 78FB  0CB1 3573 356C 25C4 24D4";}];
+    keys = [ { fingerprint = "36CA CF52 D098 CC0E 78FB  0CB1 3573 356C 25C4 24D4"; } ];
   };
   ryneeverett = {
     email = "ryneeverett@gmail.com";
@@ -23732,27 +23732,27 @@ List of active NixOS maintainers.
     github = "rypervenche";
     githubId = 1411504;
     name = "rypervenche";
-    keys = [{fingerprint = "1198 7A9F 03AE 47F0 4919  E334 6A41 2C4A ECE1 66EF";}];
+    keys = [ { fingerprint = "1198 7A9F 03AE 47F0 4919  E334 6A41 2C4A ECE1 66EF"; } ];
   };
   rytone = {
     email = "max@ryt.one";
     github = "rastertail";
     githubId = 8082305;
     name = "Maxwell Beck";
-    keys = [{fingerprint = "D260 79E3 C2BC 2E43 905B  D057 BB3E FA30 3760 A0DB";}];
+    keys = [ { fingerprint = "D260 79E3 C2BC 2E43 905B  D057 BB3E FA30 3760 A0DB"; } ];
   };
   rytswd = {
     email = "rytswd@gmail.com";
     github = "rytswd";
     githubId = 23435099;
     name = "Ryota";
-    keys = [{fingerprint = "2FAC 1A25 5175 125E F60B  BC04 B89E C8B6 EE43 39C4";}];
+    keys = [ { fingerprint = "2FAC 1A25 5175 125E F60B  BC04 B89E C8B6 EE43 39C4"; } ];
   };
   ryze = {
     name = "Ryze";
     github = "ryze312";
     githubId = 50497128;
-    keys = [{fingerprint = "73D5 BFF5 0AD7 F3C1 AF1A  AC24 9B29 6C5C EAEA AAC1";}];
+    keys = [ { fingerprint = "73D5 BFF5 0AD7 F3C1 AF1A  AC24 9B29 6C5C EAEA AAC1"; } ];
   };
   rzetterberg = {
     email = "richard.zetterberg@gmail.com";
@@ -23784,7 +23784,7 @@ List of active NixOS maintainers.
     email = "me@s0s.sh";
     github = "s0ssh";
     githubId = 168315776;
-    keys = [{fingerprint = "1D34 4976 77AD 462C CA9F  D5F1 FF16 29B1 3E89 9C1A";}];
+    keys = [ { fingerprint = "1D34 4976 77AD 462C CA9F  D5F1 FF16 29B1 3E89 9C1A"; } ];
   };
   s1341 = {
     email = "s1341@shmarya.net";
@@ -23805,7 +23805,7 @@ List of active NixOS maintainers.
     matrix = "@mark.sagikazar:matrix.org";
     github = "sagikazarmark";
     githubId = 1226384;
-    keys = [{fingerprint = "E628 C811 6FB8 1657 F706  4EA4 F251 ADDC 9D04 1C7E";}];
+    keys = [ { fingerprint = "E628 C811 6FB8 1657 F706  4EA4 F251 ADDC 9D04 1C7E"; } ];
   };
   sailord = {
     name = "Sailord";
@@ -23819,7 +23819,7 @@ List of active NixOS maintainers.
     matrix = "@sako:imagisphe.re";
     github = "Sakooooo";
     githubId = 78461130;
-    keys = [{fingerprint = "CA52 EE7B E681 720E 32B6  6792 FE52 FD65 B76E 4751";}];
+    keys = [ { fingerprint = "CA52 EE7B E681 720E 32B6  6792 FE52 FD65 B76E 4751"; } ];
   };
   samalws = {
     email = "sam@samalws.com";
@@ -23885,7 +23885,7 @@ List of active NixOS maintainers.
     github = "samlich";
     githubId = 1349989;
     name = "samlich";
-    keys = [{fingerprint = "AE8C 0836 FDF6 3FFC 9580  C588 B156 8953 B193 9F1C";}];
+    keys = [ { fingerprint = "AE8C 0836 FDF6 3FFC 9580  C588 B156 8953 B193 9F1C"; } ];
   };
   samlukeyes123 = {
     email = "samlukeyes123@gmail.com";
@@ -23904,7 +23904,7 @@ List of active NixOS maintainers.
     email = "samuel@smartineau.me";
     github = "Samuel-Martineau";
     githubId = 44237969;
-    keys = [{fingerprint = "79A1 CC17 67C7 32B6 A8A2  BF4F 71E0 8761 642D ACD2";}];
+    keys = [ { fingerprint = "79A1 CC17 67C7 32B6 A8A2  BF4F 71E0 8761 642D ACD2"; } ];
   };
   samuela = {
     email = "skainsworth@gmail.com";
@@ -23917,7 +23917,7 @@ List of active NixOS maintainers.
     email = "samuele.facenda@gmail.com";
     github = "SamueleFacenda";
     githubId = 92163673;
-    keys = [{fingerprint = "3BA5 A3DB 3239 E2AC 1F3B  68A0 0DB8 3F58 B259 6271";}];
+    keys = [ { fingerprint = "3BA5 A3DB 3239 E2AC 1F3B  68A0 0DB8 3F58 B259 6271"; } ];
   };
   samuelrivas = {
     email = "samuelrivas@gmail.com";
@@ -23942,7 +23942,7 @@ List of active NixOS maintainers.
     email = "samyak201@gmail.com";
     github = "Samyak2";
     githubId = 34161949;
-    keys = [{fingerprint = "155C F413 0129 C058 9A5F  5524 3658 73F2 F0C6 153B";}];
+    keys = [ { fingerprint = "155C F413 0129 C058 9A5F  5524 3658 73F2 F0C6 153B"; } ];
   };
   sandarukasa = {
     name = "Sandaru Kasa";
@@ -23992,7 +23992,7 @@ List of active NixOS maintainers.
     github = "sascha8a";
     githubId = 6937965;
     name = "Alexander Lampalzer";
-    keys = [{fingerprint = "0350 3136 E22C C561 30E3 A4AE 2087 9CCA CD5C D670";}];
+    keys = [ { fingerprint = "0350 3136 E22C C561 30E3 A4AE 2087 9CCA CD5C D670"; } ];
   };
   saschagrunert = {
     email = "mail@saschagrunert.de";
@@ -24171,7 +24171,7 @@ List of active NixOS maintainers.
     name = "Jamie Quigley";
     github = "Sciencentistguy";
     githubId = 4983935;
-    keys = [{fingerprint = "30BB FF3F AB0B BB3E 0435  F83C 8E8F F66E 2AE8 D970";}];
+    keys = [ { fingerprint = "30BB FF3F AB0B BB3E 0435  F83C 8E8F F66E 2AE8 D970"; } ];
   };
   scientiac = {
     email = "iac@scientiac.space";
@@ -24234,7 +24234,7 @@ List of active NixOS maintainers.
     matrix = "@Scrumplex:duckhub.io";
     github = "Scrumplex";
     githubId = 11587657;
-    keys = [{fingerprint = "E173 237A C782 296D 98F5  ADAC E13D FD4B 4712 7951";}];
+    keys = [ { fingerprint = "E173 237A C782 296D 98F5  ADAC E13D FD4B 4712 7951"; } ];
   };
   scvalex = {
     name = "Alexandru Scvorțov";
@@ -24313,7 +24313,7 @@ List of active NixOS maintainers.
     github = "seberm";
     githubId = 212597;
     name = "Otto Sabart";
-    keys = [{fingerprint = "0AF6 4C3B 1F12 14B3 8C8C  5786 1FA2 DBE6 7438 7CC3";}];
+    keys = [ { fingerprint = "0AF6 4C3B 1F12 14B3 8C8C  5786 1FA2 DBE6 7438 7CC3"; } ];
   };
   sebimarkgraf = {
     email = "sebastian-markgraf@t-online.de";
@@ -24326,7 +24326,7 @@ List of active NixOS maintainers.
     github = "sebrut";
     githubId = 3962409;
     name = "Sebastian Rutofski";
-    keys = [{fingerprint = "F1D4 8061 2830 3AF6 42DC  3867 C37F 3374 2A95 C547";}];
+    keys = [ { fingerprint = "F1D4 8061 2830 3AF6 42DC  3867 C37F 3374 2A95 C547"; } ];
   };
   sebtm = {
     email = "mail@sebastian-sellmeier.de";
@@ -24352,7 +24352,7 @@ List of active NixOS maintainers.
     matrix = "@sef:exotic.sh";
     github = "sefidel";
     githubId = 71049646;
-    keys = [{fingerprint = "8BDF DFB5 6842 2393 82A0  441B 9238 BC70 9E05 516A";}];
+    keys = [ { fingerprint = "8BDF DFB5 6842 2393 82A0  441B 9238 BC70 9E05 516A"; } ];
   };
   sehqlr = {
     name = "Sam Hatfield";
@@ -24437,7 +24437,7 @@ List of active NixOS maintainers.
     email = "sephi@fhtagn.top";
     github = "sephii";
     githubId = 754333;
-    keys = [{fingerprint = "2A9D 8E76 5EE2 237D 7B6B  A2A5 4228 AB9E C061 2ADA";}];
+    keys = [ { fingerprint = "2A9D 8E76 5EE2 237D 7B6B  A2A5 4228 AB9E C061 2ADA"; } ];
   };
   sepi = {
     email = "raffael@mancini.lu";
@@ -24463,7 +24463,7 @@ List of active NixOS maintainers.
     matrix = "@septem9er:fairydust.space";
     github = "septem9er";
     githubId = 33379902;
-    keys = [{fingerprint = "C408 07F9 8677 3D98 EFF3 0980 355A 9AFB FD8E AD33";}];
+    keys = [ { fingerprint = "C408 07F9 8677 3D98 EFF3 0980 355A 9AFB FD8E AD33"; } ];
   };
   seqizz = {
     email = "seqizz@gmail.com";
@@ -24483,7 +24483,7 @@ List of active NixOS maintainers.
     githubId = 112060595;
     email = "sergeygulin96@gmail.com";
     matrix = "@sereja:sereja.xyz";
-    keys = [{fingerprint = "AEF0 79C6 7618 8929 4124  22DB 3AB4 2DF3 F50E 3420";}];
+    keys = [ { fingerprint = "AEF0 79C6 7618 8929 4124  22DB 3AB4 2DF3 F50E 3420"; } ];
   };
   serge = {
     email = "sb@canva.com";
@@ -24507,7 +24507,7 @@ List of active NixOS maintainers.
     github = "servalcatty";
     githubId = 51969817;
     name = "Serval";
-    keys = [{fingerprint = "A317 37B3 693C 921B 480C  C629 4A2A AAA3 82F8 294C";}];
+    keys = [ { fingerprint = "A317 37B3 693C 921B 480C  C629 4A2A AAA3 82F8 294C"; } ];
   };
   sestrella = {
     email = "sestrella.me@gmail.com";
@@ -24526,7 +24526,7 @@ List of active NixOS maintainers.
     email = "sable@seyleri.us";
     github = "sableseyler";
     githubId = 1145981;
-    keys = [{fingerprint = "7246 B6E1 ABB9 9A48 4395  FD11 DC26 B921 A9E9 DBDE";}];
+    keys = [ { fingerprint = "7246 B6E1 ABB9 9A48 4395  FD11 DC26 B921 A9E9 DBDE"; } ];
   };
   sfrijters = {
     email = "sfrijters@gmail.com";
@@ -24589,8 +24589,8 @@ List of active NixOS maintainers.
     githubId = 23130178;
     name = "夜坂雅";
     keys = [
-      {fingerprint = "3237 D49E 8F81 5A45 2133  64EA 4FF3 5790 F405 53A9";}
-      {fingerprint = "AC59 7AD3 89D1 CC56 18AD  1ED9 B712 3A2B 6B0A E434";}
+      { fingerprint = "3237 D49E 8F81 5A45 2133  64EA 4FF3 5790 F405 53A9"; }
+      { fingerprint = "AC59 7AD3 89D1 CC56 18AD  1ED9 B712 3A2B 6B0A E434"; }
     ];
   };
   shadows_withal = {
@@ -24676,7 +24676,7 @@ List of active NixOS maintainers.
     github = "shayne";
     githubId = 79330;
     name = "Shayne Sweeney";
-    keys = [{fingerprint = "AFCB 29A0 F12E F367 9575  DABE 69DA 13E8 6BF4 03B0";}];
+    keys = [ { fingerprint = "AFCB 29A0 F12E F367 9575  DABE 69DA 13E8 6BF4 03B0"; } ];
   };
   shazow = {
     email = "andrey.petrov@shazow.net";
@@ -24689,8 +24689,8 @@ List of active NixOS maintainers.
     github = "sheeeng";
     githubId = 305414;
     keys = [
-      {fingerprint = "444E 47CF 8B37 E775 83B2  4F15 0CDB E529 04CA 3543";}
-      {fingerprint = "B4C7 C8B9 F60F 1C8D B9F4  7E63 F104 C3F6 5943 8426";}
+      { fingerprint = "444E 47CF 8B37 E775 83B2  4F15 0CDB E529 04CA 3543"; }
+      { fingerprint = "B4C7 C8B9 F60F 1C8D B9F4  7E63 F104 C3F6 5943 8426"; }
     ];
     matrix = "@sheeeng:matrix.org";
     name = "Leonard Sheng Sheng Lee";
@@ -24761,7 +24761,7 @@ List of active NixOS maintainers.
     name = "Shiryel";
     github = "shiryel";
     githubId = 35617139;
-    keys = [{fingerprint = "AB63 4CD9 3322 BD42 6231  F764 C404 1EA6 B326 33DE";}];
+    keys = [ { fingerprint = "AB63 4CD9 3322 BD42 6231  F764 C404 1EA6 B326 33DE"; } ];
   };
   shivaraj-bh = {
     email = "sbh69840@gmail.com";
@@ -24828,7 +24828,7 @@ List of active NixOS maintainers.
     email = "shreerammodi10@gmail.com";
     github = "shreerammodi";
     githubId = 67710369;
-    keys = [{fingerprint = "EA88 EA07 26E9 6CBF 6365  3966 163B 16EE 76ED 24CE";}];
+    keys = [ { fingerprint = "EA88 EA07 26E9 6CBF 6365  3966 163B 16EE 76ED 24CE"; } ];
   };
   shunueda = {
     name = "Shun Ueda";
@@ -24846,7 +24846,7 @@ List of active NixOS maintainers.
     githubId = 49711232;
     github = "ShyAssassin";
     email = "ShyAssassin@assassin.dev";
-    keys = [{fingerprint = "370E 8296 12AF D0E1 9A1A  88F6 AA81 2447 4716 E56D";}];
+    keys = [ { fingerprint = "370E 8296 12AF D0E1 9A1A  88F6 AA81 2447 4716 E56D"; } ];
   };
   shyim = {
     email = "s.sayakci@gmail.com";
@@ -24920,7 +24920,7 @@ List of active NixOS maintainers.
     matrix = "@sigmasquadron:matrix.org";
     github = "SigmaSquadron";
     githubId = 174749595;
-    keys = [{fingerprint = "E3CD E225 47C6 2DB6 6CCD  BC06 CC3A E2EA 0000 0000";}];
+    keys = [ { fingerprint = "E3CD E225 47C6 2DB6 6CCD  BC06 CC3A E2EA 0000 0000"; } ];
   };
   sigmike = {
     email = "mike+nixpkgs@lepton.fr";
@@ -24934,7 +24934,7 @@ List of active NixOS maintainers.
     github = "sikmir";
     githubId = 688044;
     name = "Nikolay Korotkiy";
-    keys = [{fingerprint = "ADF4 C13D 0E36 1240 BD01  9B51 D1DE 6D7F 6936 63A5";}];
+    keys = [ { fingerprint = "ADF4 C13D 0E36 1240 BD01  9B51 D1DE 6D7F 6936 63A5"; } ];
   };
   silky = {
     name = "Noon van der Silk";
@@ -24948,7 +24948,7 @@ List of active NixOS maintainers.
     matrix = "@sils:vhack.eu";
     github = "s1ls";
     githubId = 91412114;
-    keys = [{fingerprint = "C1DA A551 B422 7A6F 3FD9  6B3A 467B 7D12 9EA7 3AC9";}];
+    keys = [ { fingerprint = "C1DA A551 B422 7A6F 3FD9  6B3A 467B 7D12 9EA7 3AC9"; } ];
   };
   silvanshade = {
     github = "silvanshade";
@@ -25068,7 +25068,7 @@ List of active NixOS maintainers.
     github = "siriobalmelli";
     githubId = 23038812;
     name = "Sirio Balmelli";
-    keys = [{fingerprint = "B234 EFD4 2B42 FE81 EE4D  7627 F72C 4A88 7F9A 24CA";}];
+    keys = [ { fingerprint = "B234 EFD4 2B42 FE81 EE4D  7627 F72C 4A88 7F9A 24CA"; } ];
   };
   sironheart = {
     email = "git@beisenherz.dev";
@@ -25141,7 +25141,7 @@ List of active NixOS maintainers.
     email = "steven.keuchel@gmail.com";
     github = "skeuchel";
     githubId = 617130;
-    keys = [{fingerprint = "C4F7 46C7 B560 38D8 210F  0288 5877 DEE9 7428 557F";}];
+    keys = [ { fingerprint = "C4F7 46C7 B560 38D8 210F  0288 5877 DEE9 7428 557F"; } ];
   };
   skohtv = {
     name = "Skoh";
@@ -25211,7 +25211,7 @@ List of active NixOS maintainers.
     github = "sleroq";
     matrix = "@sleroq:sleroq.link";
     githubId = 52239427;
-    keys = [{fingerprint = "2502 640F 4254 7933 FEF1  7A33 3414 5C1D B76E 618F";}];
+    keys = [ { fingerprint = "2502 640F 4254 7933 FEF1  7A33 3414 5C1D B76E 618F"; } ];
   };
   SlothOfAnarchy = {
     email = "slothofanarchy1@gmail.com";
@@ -25226,21 +25226,21 @@ List of active NixOS maintainers.
     github = "slotThe";
     matrix = "@slot-:matrix.org";
     githubId = 50166980;
-    keys = [{fingerprint = "4896 FB6C 9528 46C3 414C 2475 C927 DE8C 7DFD 57B8";}];
+    keys = [ { fingerprint = "4896 FB6C 9528 46C3 414C 2475 C927 DE8C 7DFD 57B8"; } ];
   };
   slwst = {
     email = "email@slw.st";
     github = "slwst";
     githubId = 11047377;
     name = "slwst";
-    keys = [{fingerprint = "6CEB 4A2F E6DC C345 1B2B  4733 AD52 C5FB 3EFE CC7A";}];
+    keys = [ { fingerprint = "6CEB 4A2F E6DC C345 1B2B  4733 AD52 C5FB 3EFE CC7A"; } ];
   };
   smakarov = {
     email = "setser200018@gmail.com";
     github = "SeTSeR";
     githubId = 12733495;
     name = "Sergey Makarov";
-    keys = [{fingerprint = "6F8A 18AE 4101 103F 3C54  24B9 6AA2 3A11 93B7 064B";}];
+    keys = [ { fingerprint = "6F8A 18AE 4101 103F 3C54  24B9 6AA2 3A11 93B7 064B"; } ];
   };
   smancill = {
     email = "smancill@smancill.dev";
@@ -25253,7 +25253,7 @@ List of active NixOS maintainers.
     github = "smaret";
     githubId = 95471;
     name = "Sébastien Maret";
-    keys = [{fingerprint = "4242 834C D401 86EF 8281  4093 86E3 0E5A 0F5F C59C";}];
+    keys = [ { fingerprint = "4242 834C D401 86EF 8281  4093 86E3 0E5A 0F5F C59C"; } ];
   };
   smasher164 = {
     email = "aindurti@gmail.com";
@@ -25279,7 +25279,7 @@ List of active NixOS maintainers.
     email = "mason.bourgeois@gmail.com";
     github = "Smona";
     githubId = 7091399;
-    keys = [{fingerprint = "897E 6BE3 0345 B43D CADD  05B7 290F CF08 1AED B3EC";}];
+    keys = [ { fingerprint = "897E 6BE3 0345 B43D CADD  05B7 290F CF08 1AED B3EC"; } ];
   };
   smonson = {
     name = "Samuel Monson";
@@ -25394,7 +25394,7 @@ List of active NixOS maintainers.
     name = "Soham S Gumaste";
     github = "SohamG";
     githubId = 7116239;
-    keys = [{fingerprint = "E067 520F 5EF2 C175 3F60  50C0 BA46 725F 6A26 7442";}];
+    keys = [ { fingerprint = "E067 520F 5EF2 C175 3F60  50C0 BA46 725F 6A26 7442"; } ];
   };
   solson = {
     email = "scott@solson.me";
@@ -25471,7 +25471,7 @@ List of active NixOS maintainers.
     matrix = "@soywod:matrix.org";
     github = "soywod";
     githubId = 10437171;
-    keys = [{fingerprint = "75F0 AB7C FE01 D077 AEE6  CAFD 353E 4A18 EE0F AB72";}];
+    keys = [ { fingerprint = "75F0 AB7C FE01 D077 AEE6  CAFD 353E 4A18 EE0F AB72"; } ];
   };
   spacedentist = {
     email = "sp@cedenti.st";
@@ -25556,7 +25556,7 @@ List of active NixOS maintainers.
     github = "sportshead";
     githubId = 32637656;
     name = "sportshead";
-    keys = [{fingerprint = "A6B6 D031 782E BDF7 631A  8E7E A874 DB2C BFD3 CFD0";}];
+    keys = [ { fingerprint = "A6B6 D031 782E BDF7 631A  8E7E A874 DB2C BFD3 CFD0"; } ];
   };
   spreetin = {
     email = "spreetin@protonmail.com";
@@ -25587,7 +25587,7 @@ List of active NixOS maintainers.
     name = "squat";
     github = "squat";
     githubId = 20484159;
-    keys = [{fingerprint = "F246 425A 7650 6F37 0552  BA8D DEA9 C405 09D9 65F5";}];
+    keys = [ { fingerprint = "F246 425A 7650 6F37 0552  BA8D DEA9 C405 09D9 65F5"; } ];
   };
   squishykid = {
     github = "squishykid";
@@ -25678,7 +25678,7 @@ List of active NixOS maintainers.
     email = "starcraft66@gmail.com";
     github = "starcraft66";
     githubId = 1858154;
-    keys = [{fingerprint = "8597 4506 EC69 5392 0443  0805 9D98 CDAC FF04 FD78";}];
+    keys = [ { fingerprint = "8597 4506 EC69 5392 0443  0805 9D98 CDAC FF04 FD78"; } ];
   };
   stargate01 = {
     email = "christoph.honal@web.de";
@@ -25751,7 +25751,7 @@ List of active NixOS maintainers.
     github = "Stebalien";
     githubId = 310393;
     name = "Steven Allen";
-    keys = [{fingerprint = "327B 20CE 21EA 68CF A774  8675 7C92 3221 5899 410C";}];
+    keys = [ { fingerprint = "327B 20CE 21EA 68CF A774  8675 7C92 3221 5899 410C"; } ];
   };
   steeleduncan = {
     email = "steeleduncan@hotmail.com";
@@ -25788,7 +25788,7 @@ List of active NixOS maintainers.
     email = "homicide@disroot.org";
     github = "stellessia";
     githubId = 81514356;
-    keys = [{fingerprint = "38E8 7F79 AE86 CA98 F8BC  45F8 1060 00A0 5E5B DB90";}];
+    keys = [ { fingerprint = "38E8 7F79 AE86 CA98 F8BC  45F8 1060 00A0 5E5B DB90"; } ];
   };
   stepbrobd = {
     name = "Yifei Sun";
@@ -25809,7 +25809,7 @@ List of active NixOS maintainers.
     email = "stephen.huan@cgdct.moe";
     github = "stephen-huan";
     githubId = 20411956;
-    keys = [{fingerprint = "EA6E 2794 8C7D BF5D 0DF0  85A1 0FBC 2E3B A99D D60E";}];
+    keys = [ { fingerprint = "EA6E 2794 8C7D BF5D 0DF0  85A1 0FBC 2E3B A99D D60E"; } ];
   };
   stephenmw = {
     email = "stephen@q5comm.com";
@@ -25839,7 +25839,7 @@ List of active NixOS maintainers.
     email = "steven@steshaw.org";
     github = "steshaw";
     githubId = 45735;
-    keys = [{fingerprint = "0AFE 77F7 474D 1596 EE55  7A29 1D9A 17DF D23D CB91";}];
+    keys = [ { fingerprint = "0AFE 77F7 474D 1596 EE55  7A29 1D9A 17DF D23D CB91"; } ];
   };
   steve-chavez = {
     email = "stevechavezast@gmail.com";
@@ -25870,7 +25870,7 @@ List of active NixOS maintainers.
     github = "stevestreza";
     githubId = 28552;
     name = "Steve Streza";
-    keys = [{fingerprint = "DFED 4E42 34E7 348C 57D4  6568 C4DC 30F8 5ABC 6FA1";}];
+    keys = [ { fingerprint = "DFED 4E42 34E7 348C 57D4  6568 C4DC 30F8 5ABC 6FA1"; } ];
   };
   stianlagstad = {
     email = "stianlagstad@gmail.com";
@@ -25889,7 +25889,7 @@ List of active NixOS maintainers.
     github = "StillerHarpo";
     githubId = 25526706;
     name = "Florian Engel";
-    keys = [{fingerprint = "4E2D9B26940E0DABF376B7AF76762421D45837DE";}];
+    keys = [ { fingerprint = "4E2D9B26940E0DABF376B7AF76762421D45837DE"; } ];
     matrix = "@qe7ftcyrpg:matrix.org";
   };
   stites = {
@@ -25903,7 +25903,7 @@ List of active NixOS maintainers.
     github = "storopoli";
     githubId = 43353831;
     name = "Jose Storopoli";
-    keys = [{fingerprint = "B8C0 1A87 C046 33C9 F6CD  0DA2 1BD3 8BE8 D065 3A7A";}];
+    keys = [ { fingerprint = "B8C0 1A87 C046 33C9 F6CD  0DA2 1BD3 8BE8 D065 3A7A"; } ];
     matrix = "@jose:storopoli.com";
   };
   strager = {
@@ -25971,7 +25971,7 @@ List of active NixOS maintainers.
     matrix = "@stv0ge:matrix.org";
     github = "stv0g";
     githubId = 285829;
-    keys = [{fingerprint = "09BE 3BAE 8D55 D4CD 8579  285A 9675 EAC3 4897 E6E2";}];
+    keys = [ { fingerprint = "09BE 3BAE 8D55 D4CD 8579  285A 9675 EAC3 4897 E6E2"; } ];
   };
   SubhrajyotiSen = {
     email = "subhrajyoti12@gmail.com";
@@ -25996,7 +25996,7 @@ List of active NixOS maintainers.
     github = "sudoforge";
     githubId = 3893293;
     name = "sudoforge";
-    keys = [{fingerprint = "7EBCE51F278D30AE1C34036341BF61468C327D5A";}];
+    keys = [ { fingerprint = "7EBCE51F278D30AE1C34036341BF61468C327D5A"; } ];
   };
   sudosubin = {
     email = "sudosubin@gmail.com";
@@ -26284,7 +26284,7 @@ List of active NixOS maintainers.
     github = "t4ccer";
     githubId = 64430288;
     name = "Tomasz Maciosowski";
-    keys = [{fingerprint = "6866 981C 4992 4D64 D154  E1AC 19E5 A2D8 B1E4 3F19";}];
+    keys = [ { fingerprint = "6866 981C 4992 4D64 D154  E1AC 19E5 A2D8 B1E4 3F19"; } ];
   };
   t4sm5n = {
     email = "t4sm5n@gmail.com";
@@ -26333,7 +26333,7 @@ List of active NixOS maintainers.
     github = "taikx4";
     githubId = 94917129;
     name = "taikx4";
-    keys = [{fingerprint = "6B02 8103 C4E5 F68C D77C  9E54 CCD5 2C7B 37BB 837E";}];
+    keys = [ { fingerprint = "6B02 8103 C4E5 F68C D77C  9E54 CCD5 2C7B 37BB 837E"; } ];
   };
   tailhook = {
     email = "paul@colomiets.name";
@@ -26486,7 +26486,7 @@ List of active NixOS maintainers.
     github = "tbaldwin-dev";
     githubId = 220447215;
     name = "Trent Baldwin";
-    keys = [{fingerprint = "930C 3A61 F911 1296 7DA5  56D1 665A 9E2A FCDD 68AA";}];
+    keys = [ { fingerprint = "930C 3A61 F911 1296 7DA5  56D1 665A 9E2A FCDD 68AA"; } ];
   };
   tbidne = {
     email = "tbidne@protonmail.com";
@@ -26522,7 +26522,7 @@ List of active NixOS maintainers.
     email = "contact@tchekda.fr";
     github = "Tchekda";
     githubId = 23559888;
-    keys = [{fingerprint = "44CE A8DD 3B31 49CD 6246  9D8F D0A0 07ED A4EA DA0F";}];
+    keys = [ { fingerprint = "44CE A8DD 3B31 49CD 6246  9D8F D0A0 07ED A4EA DA0F"; } ];
     name = "David Tchekachev";
   };
   tcheronneau = {
@@ -26607,7 +26607,7 @@ List of active NixOS maintainers.
     matrix = "@tejing:matrix.org";
     github = "tejing1";
     githubId = 5663576;
-    keys = [{fingerprint = "6F0F D43B 80E5 583E 60FC  51DC 4936 D067 EB12 AB32";}];
+    keys = [ { fingerprint = "6F0F D43B 80E5 583E 60FC  51DC 4936 D067 EB12 AB32"; } ];
   };
   telotortium = {
     email = "rirelan@gmail.com";
@@ -26681,14 +26681,14 @@ List of active NixOS maintainers.
     email = "terry@terryg.org";
     github = "TerryGarcia";
     githubId = 159372832;
-    keys = [{fingerprint = "6F54 C08C 37C8 EC78 15FA  0D01 A721 8CBA 2D80 15C3";}];
+    keys = [ { fingerprint = "6F54 C08C 37C8 EC78 15FA  0D01 A721 8CBA 2D80 15C3"; } ];
   };
   Tert0 = {
     name = "Tert0";
     github = "Tert0";
     githubId = 62036464;
     email = "tert0byte@gmail.com";
-    keys = [{fingerprint = "F899 D3B5 00BF 98AE 9097  F616 7069 D89F 9E5C 97ED";}];
+    keys = [ { fingerprint = "F899 D3B5 00BF 98AE 9097  F616 7069 D89F 9E5C 97ED"; } ];
   };
   tesq0 = {
     email = "mikolaj.galkowski@gmail.com";
@@ -26712,7 +26712,7 @@ List of active NixOS maintainers.
     email = "anton@tetov.se";
     github = "tetov";
     githubId = 14882117;
-    keys = [{fingerprint = "2B4D 0035 AFF0 F7DA CE5B  29D7 337D DB57 4A88 34DB";}];
+    keys = [ { fingerprint = "2B4D 0035 AFF0 F7DA CE5B  29D7 337D DB57 4A88 34DB"; } ];
     name = "Anton Tetov";
   };
   teutat3s = {
@@ -26721,7 +26721,7 @@ List of active NixOS maintainers.
     github = "teutat3s";
     githubId = 10206665;
     name = "teutat3s";
-    keys = [{fingerprint = "81A1 1C61 F413 8C84 9139  A4FA 18DA E600 A6BB E705";}];
+    keys = [ { fingerprint = "81A1 1C61 F413 8C84 9139  A4FA 18DA E600 A6BB E705"; } ];
   };
   textshell = {
     email = "textshell@uchuujin.de";
@@ -26795,7 +26795,7 @@ List of active NixOS maintainers.
     matrix = "@thbltp:matrix.org";
     github = "thblt";
     githubId = 2453136;
-    keys = [{fingerprint = "D2A2 F0A1 E7A8 5E6F B711  DEE5 63A4 4817 A52E AB7B";}];
+    keys = [ { fingerprint = "D2A2 F0A1 E7A8 5E6F B711  DEE5 63A4 4817 A52E AB7B"; } ];
   };
   the-argus = {
     email = "i.mcfarlane2002@gmail.com";
@@ -26809,7 +26809,7 @@ List of active NixOS maintainers.
     email = "dev@theaninova.de";
     github = "Theaninova";
     githubId = 19289296;
-    keys = [{fingerprint = "6C9E EFC5 1AE0 0131 78DE  B9C8 68FF FB1E C187 88CA";}];
+    keys = [ { fingerprint = "6C9E EFC5 1AE0 0131 78DE  B9C8 68FF FB1E C187 88CA"; } ];
   };
   TheBrainScrambler = {
     email = "esthromeris@riseup.net";
@@ -26823,14 +26823,14 @@ List of active NixOS maintainers.
     matrix = "@capypara:matrix.org";
     github = "theCapypara";
     githubId = 3512122;
-    keys = [{fingerprint = "5F29 132D EFA8 5DA0 B598  5BF2 5941 754C 1CDE 33BB";}];
+    keys = [ { fingerprint = "5F29 132D EFA8 5DA0 B598  5BF2 5941 754C 1CDE 33BB"; } ];
   };
   TheColorman = {
     name = "colorman";
     email = "nixpkgs@colorman.me";
     github = "TheColorman";
     githubId = 18369995;
-    keys = [{fingerprint = "3D8C A43C FBA2 5D28 0196  19F0 AB11 0475 B417 291D";}];
+    keys = [ { fingerprint = "3D8C A43C FBA2 5D28 0196  19F0 AB11 0475 B417 291D"; } ];
   };
   theconcierge = {
     name = "TheConcierge";
@@ -26880,7 +26880,7 @@ List of active NixOS maintainers.
     email = "anisimovkosta19@gmail.com";
     github = "TheKostins";
     githubId = 39405421;
-    keys = [{fingerprint = "B216 7B33 E248 097F D82A  991D C94D 589A 4D0D CDD2";}];
+    keys = [ { fingerprint = "B216 7B33 E248 097F D82A  991D C94D 589A 4D0D CDD2"; } ];
   };
   thelegy = {
     email = "mail+nixos@0jb.de";
@@ -26917,7 +26917,7 @@ List of active NixOS maintainers.
     email = "theobori@disroot.org";
     github = "theobori";
     githubId = 71843723;
-    keys = [{fingerprint = "0636 56A5 6E31 5FFD BE46  8522 6D22 B068 2CCF 9294";}];
+    keys = [ { fingerprint = "0636 56A5 6E31 5FFD BE46  8522 6D22 B068 2CCF 9294"; } ];
   };
   theonlymrcat = {
     name = "Max Guppy";
@@ -26936,7 +26936,7 @@ List of active NixOS maintainers.
     email = "tpzker@thepuzzlemaker.info";
     github = "ThePuzzlemaker";
     githubId = 12666617;
-    keys = [{fingerprint = "7095 C20A 9224 3DB6 5177  07B0 968C D9D7 1C9F BB6C";}];
+    keys = [ { fingerprint = "7095 C20A 9224 3DB6 5177  07B0 968C D9D7 1C9F BB6C"; } ];
   };
   therealansh = {
     email = "tyagiansh23@gmail.com";
@@ -26955,7 +26955,7 @@ List of active NixOS maintainers.
     github = "rouven0";
     githubId = 72568063;
     name = "Rouven Seifert";
-    keys = [{fingerprint = "1169 87A8 DD3F 78FF 8601  BF4D B95E 8FE6 B11C 4D09";}];
+    keys = [ { fingerprint = "1169 87A8 DD3F 78FF 8601  BF4D B95E 8FE6 B11C 4D09"; } ];
   };
   theredstonedev = {
     email = "theredstonedev@devellight.space";
@@ -26985,7 +26985,7 @@ List of active NixOS maintainers.
     email = "me@thesola.io";
     github = "Thesola10";
     githubId = 7287268;
-    keys = [{fingerprint = "1D05 13A6 1AC4 0D8D C6D6  5F2C 8924 5619 BEBB 95BA";}];
+    keys = [ { fingerprint = "1D05 13A6 1AC4 0D8D C6D6  5F2C 8924 5619 BEBB 95BA"; } ];
     name = "Karim Vergnes";
   };
   thetallestjj = {
@@ -27012,7 +27012,7 @@ List of active NixOS maintainers.
     githubId = 875885;
     name = "Konstantin Bogdanov";
     keys = [
-      {fingerprint = "3221 7A73 EB95 0E9E E550  36A3 DB39 9448 D9FE 52F1";}
+      { fingerprint = "3221 7A73 EB95 0E9E E550  36A3 DB39 9448 D9FE 52F1"; }
     ];
   };
   theverygaming = {
@@ -27171,7 +27171,7 @@ List of active NixOS maintainers.
     github = "Thunderbottom";
     githubId = 11243138;
     name = "Chinmay D. Pai";
-    keys = [{fingerprint = "7F3E EEAA EE66 93CC 8782  042A 7550 7BE2 56F4 0CED";}];
+    keys = [ { fingerprint = "7F3E EEAA EE66 93CC 8782  042A 7550 7BE2 56F4 0CED"; } ];
   };
   thunze = {
     name = "Tom Hunze";
@@ -27307,7 +27307,7 @@ List of active NixOS maintainers.
     github = "titaniumtown";
     githubId = 11786225;
     matrix = "@titaniumtown:envs.net";
-    keys = [{fingerprint = "D15E 4754 FE1A EDA1 5A6D  4702 9AB2 8AC1 0ECE 533D";}];
+    keys = [ { fingerprint = "D15E 4754 FE1A EDA1 5A6D  4702 9AB2 8AC1 0ECE 533D"; } ];
   };
   tjkeller = {
     email = "tjk@tjkeller.xyz";
@@ -27320,7 +27320,7 @@ List of active NixOS maintainers.
     github = "tkerber";
     githubId = 5722198;
     name = "Thomas Kerber";
-    keys = [{fingerprint = "556A 403F B0A2 D423 F656  3424 8489 B911 F9ED 617B";}];
+    keys = [ { fingerprint = "556A 403F B0A2 D423 F656  3424 8489 B911 F9ED 617B"; } ];
   };
   tljuniper = {
     email = "tljuniper1@gmail.com";
@@ -27395,7 +27395,7 @@ List of active NixOS maintainers.
     github = "toastal";
     githubId = 561087;
     name = "toastal";
-    keys = [{fingerprint = "7944 74B7 D236 DAB9 C9EF  E7F9 5CCE 6F14 66D4 7C9E";}];
+    keys = [ { fingerprint = "7944 74B7 D236 DAB9 C9EF  E7F9 5CCE 6F14 66D4 7C9E"; } ];
   };
   toasteruwu = {
     email = "Aki@ToasterUwU.com";
@@ -27450,7 +27450,7 @@ List of active NixOS maintainers.
     githubId = 62384384;
     matrix = "@tomasajt:matrix.org";
     name = "TomaSajt";
-    keys = [{fingerprint = "8CA9 8016 F44D B717 5B44  6032 F011 163C 0501 22A1";}];
+    keys = [ { fingerprint = "8CA9 8016 F44D B717 5B44  6032 F011 163C 0501 22A1"; } ];
   };
   tomaskala = {
     email = "public+nixpkgs@tomaskala.com";
@@ -27513,7 +27513,7 @@ List of active NixOS maintainers.
     github = "tomodachi94";
     githubId = 68489118;
     name = "Tomodachi94";
-    keys = [{fingerprint = "B208 D6E5 B8ED F47D 5687  627B 2E27 5F21 C4D5 54A3";}];
+    keys = [ { fingerprint = "B208 D6E5 B8ED F47D 5687  627B 2E27 5F21 C4D5 54A3"; } ];
   };
   tomsmeets = {
     email = "tom.tsmeets@gmail.com";
@@ -27825,7 +27825,7 @@ List of active NixOS maintainers.
     github = "tuxinaut";
     githubId = 722482;
     name = "Denny Schäfer";
-    keys = [{fingerprint = "C752 0E49 4D92 1740 D263  C467 B057 455D 1E56 7270";}];
+    keys = [ { fingerprint = "C752 0E49 4D92 1740 D263  C467 B057 455D 1E56 7270"; } ];
   };
   tuxy = {
     email = "lastpass7565@gmail.com";
@@ -27880,7 +27880,7 @@ List of active NixOS maintainers.
     email = "twhitehead@gmail.com";
     github = "twhitehead";
     githubId = 787843;
-    keys = [{fingerprint = "E631 8869 586F 99B4 F6E6  D785 5942 58F0 389D 2802";}];
+    keys = [ { fingerprint = "E631 8869 586F 99B4 F6E6  D785 5942 58F0 389D 2802"; } ];
   };
   twitchy0 = {
     email = "code@nitinpassa.com";
@@ -27893,7 +27893,7 @@ List of active NixOS maintainers.
     email = "tom@bibbu.net";
     github = "twz123";
     githubId = 1215104;
-    keys = [{fingerprint = "B1FD 4E2A 84B2 2379 F4BF  2EF5 FE33 A228 2371 E831";}];
+    keys = [ { fingerprint = "B1FD 4E2A 84B2 2379 F4BF  2EF5 FE33 A228 2371 E831"; } ];
   };
   txkyel = {
     github = "txkyel";
@@ -27915,7 +27915,7 @@ List of active NixOS maintainers.
     name = "Tygo van den Hurk";
     github = "Tygo-van-den-Hurk";
     githubId = 91738110;
-    keys = [{fingerprint = "1AAE 628A 2D49 0597 17AE  A7F8 7CA2 CBB2 7505 8A44";}];
+    keys = [ { fingerprint = "1AAE 628A 2D49 0597 17AE  A7F8 7CA2 CBB2 7505 8A44"; } ];
   };
   tylerjl = {
     email = "tyler+nixpkgs@langlois.to";
@@ -27997,7 +27997,7 @@ List of active NixOS maintainers.
     github = "ulinja";
     githubId = 56582668;
     name = "Julian Lobbes";
-    keys = [{fingerprint = "24D9 B20A 65C2 DFB9 8E6A  754C 8EC4 6A5E 6743 3524";}];
+    keys = [ { fingerprint = "24D9 B20A 65C2 DFB9 8E6A  754C 8EC4 6A5E 6743 3524"; } ];
   };
   ulrikstrid = {
     email = "ulrik.strid@outlook.com";
@@ -28029,14 +28029,14 @@ List of active NixOS maintainers.
     matrix = "@unhidden0174:matrix.org";
     github = "unclamped";
     githubId = 104658278;
-    keys = [{fingerprint = "57A2 CC43 3068 CB62 89C1  F1DA 9137 BB2E 77AD DE7E";}];
+    keys = [ { fingerprint = "57A2 CC43 3068 CB62 89C1  F1DA 9137 BB2E 77AD DE7E"; } ];
   };
   unclechu = {
     name = "Viacheslav Lotsmanov";
     email = "lotsmanov89@gmail.com";
     github = "unclechu";
     githubId = 799353;
-    keys = [{fingerprint = "EE59 5E29 BB5B F2B3 5ED2  3F1C D276 FF74 6700 7335";}];
+    keys = [ { fingerprint = "EE59 5E29 BB5B F2B3 5ED2  3F1C D276 FF74 6700 7335"; } ];
   };
   undefined-landmark = {
     name = "bas";
@@ -28049,7 +28049,7 @@ List of active NixOS maintainers.
     email = "i@undefined.moe";
     github = "undefined-moe";
     githubId = 29992205;
-    keys = [{fingerprint = "6684 4E7D D213 C75D 8828  6215 C714 A58B 6C1E 0F52";}];
+    keys = [ { fingerprint = "6684 4E7D D213 C75D 8828  6215 C714 A58B 6C1E 0F52"; } ];
   };
   ungeskriptet = {
     name = "David Wronek";
@@ -28062,7 +28062,7 @@ List of active NixOS maintainers.
     github = "unhammer";
     githubId = 56868;
     name = "Kevin Brubeck Unhammer";
-    keys = [{fingerprint = "50D4 8796 0B86 3F05 4B6A  12F9 7426 06DE 766A C60C";}];
+    keys = [ { fingerprint = "50D4 8796 0B86 3F05 4B6A  12F9 7426 06DE 766A C60C"; } ];
   };
   unode = {
     email = "alves.rjc@gmail.com";
@@ -28105,7 +28105,7 @@ List of active NixOS maintainers.
     email = "code@usertam.dev";
     github = "usertam";
     githubId = 22500027;
-    keys = [{fingerprint = "EC4E E490 3C82 3698 2CAB  D206 2D87 60B0 229E 2560";}];
+    keys = [ { fingerprint = "EC4E E490 3C82 3698 2CAB  D206 2D87 60B0 229E 2560"; } ];
   };
   uskudnik = {
     email = "urban.skudnik@gmail.com";
@@ -28176,7 +28176,7 @@ List of active NixOS maintainers.
     email = "mail@v3rm1n.dev";
     github = "v3rm1n0";
     githubId = 57269010;
-    keys = [{fingerprint = "58E4 2840 D274 49A5 5948  78AA 85F3 7D09 1304 5718";}];
+    keys = [ { fingerprint = "58E4 2840 D274 49A5 5948  78AA 85F3 7D09 1304 5718"; } ];
   };
   vaavaav = {
     name = "Pedro Peixoto";
@@ -28257,7 +28257,7 @@ List of active NixOS maintainers.
     github = "VergeDX";
     githubId = 25173827;
     name = "Vanilla";
-    keys = [{fingerprint = "2649 340C C909 F821 D251  6714 3750 028E D04F A42E";}];
+    keys = [ { fingerprint = "2649 340C C909 F821 D251  6714 3750 028E D04F A42E"; } ];
   };
   vanschelven = {
     email = "klaas@vanschelven.com";
@@ -28314,7 +28314,7 @@ List of active NixOS maintainers.
     matrix = "@vcunat:matrix.org";
     github = "vcunat";
     githubId = 1785925;
-    keys = [{fingerprint = "B600 6460 B60A 80E7 8206  2449 E747 DF1F 9575 A3AA";}];
+    keys = [ { fingerprint = "B600 6460 B60A 80E7 8206  2449 E747 DF1F 9575 A3AA"; } ];
   };
   vdemeester = {
     email = "vincent@sbr.pm";
@@ -28339,7 +28339,7 @@ List of active NixOS maintainers.
     email = "mail@vincent-haupert.de";
     github = "veehaitch";
     githubId = 15069839;
-    keys = [{fingerprint = "4D23 ECDF 880D CADF 5ECA  4458 874B D6F9 16FA A742";}];
+    keys = [ { fingerprint = "4D23 ECDF 880D CADF 5ECA  4458 874B D6F9 16FA A742"; } ];
   };
   vel = {
     email = "llathasa@outlook.com";
@@ -28382,7 +28382,7 @@ List of active NixOS maintainers.
     email = "me@skye.vg";
     github = "vgskye";
     githubId = 116078858;
-    keys = [{fingerprint = "CDEA 7E04 69E3 0885 A754  4B05 0104 BC05 F41B 77B8";}];
+    keys = [ { fingerprint = "CDEA 7E04 69E3 0885 A754  4B05 0104 BC05 F41B 77B8"; } ];
   };
   videl = {
     email = "thibaut.smith@mailbox.org";
@@ -28412,7 +28412,7 @@ List of active NixOS maintainers.
     github = "vikanezrimaya";
     githubId = 7953163;
     name = "Vika Shleina";
-    keys = [{fingerprint = "5814 50EB 6E17 E715 7C63  E7F1 9879 8C3C 4D68 8D6D";}];
+    keys = [ { fingerprint = "5814 50EB 6E17 E715 7C63  E7F1 9879 8C3C 4D68 8D6D"; } ];
   };
   viktornordling = {
     email = "antique_paler_0i@icloud.com";
@@ -28437,7 +28437,7 @@ List of active NixOS maintainers.
     github = "vincentbernat";
     githubId = 631446;
     name = "Vincent Bernat";
-    keys = [{fingerprint = "AEF2 3487 66F3 71C6 89A7  3600 95A4 2FE8 3535 25F9";}];
+    keys = [ { fingerprint = "AEF2 3487 66F3 71C6 89A7  3600 95A4 2FE8 3535 25F9"; } ];
   };
   vinetos = {
     name = "vinetos";
@@ -28511,7 +28511,7 @@ List of active NixOS maintainers.
     github = "ViZiD";
     githubId = 7444430;
     name = "Radik Islamov";
-    keys = [{fingerprint = "5779 01B8 C620 E064 4212  C6FC F396 46E8 0C71 08E7";}];
+    keys = [ { fingerprint = "5779 01B8 C620 E064 4212  C6FC F396 46E8 0C71 08E7"; } ];
   };
   vji = {
     email = "mail@viktor.im";
@@ -28559,7 +28559,7 @@ List of active NixOS maintainers.
     github = "vncsb";
     githubId = 19562240;
     name = "Vinicius Bernardino";
-    keys = [{fingerprint = "F0D3 920C 722A 541F 0CCD  66E3 A7BA BA05 3D78 E7CA";}];
+    keys = [ { fingerprint = "F0D3 920C 722A 541F 0CCD  66E3 A7BA BA05 3D78 E7CA"; } ];
   };
   vnpower = {
     email = "vnpower@loang.net";
@@ -28572,7 +28572,7 @@ List of active NixOS maintainers.
     github = "vog";
     githubId = 412749;
     name = "Volker Diels-Grabsch";
-    keys = [{fingerprint = "A7E6 9C4F 69DC 5D6C FC84  EE34 A29F BD51 5F89 90AF";}];
+    keys = [ { fingerprint = "A7E6 9C4F 69DC 5D6C FC84  EE34 A29F BD51 5F89 90AF"; } ];
   };
   voidless = {
     email = "julius.schmitt@yahoo.de";
@@ -28621,7 +28621,7 @@ List of active NixOS maintainers.
     name = "Dmitry Voronin";
     github = "voronind-com";
     githubId = 22127600;
-    keys = [{fingerprint = "3241 FDAD 82A7 E22D 4279  F405 913F 3267 9278 2E1C";}];
+    keys = [ { fingerprint = "3241 FDAD 82A7 E22D 4279  F405 913F 3267 9278 2E1C"; } ];
   };
   votava = {
     email = "votava@gmail.com";
@@ -28741,7 +28741,7 @@ List of active NixOS maintainers.
     email = "williamvphan@yahoo.fr";
     github = "wahtique";
     githubId = 55251330;
-    keys = [{fingerprint = "9262 E3A7 D129 C4DD A7C1  26CE 370D D9BE 9121 F0B3";}];
+    keys = [ { fingerprint = "9262 E3A7 D129 C4DD A7C1  26CE 370D D9BE 9121 F0B3"; } ];
   };
   waiting-for-dev = {
     email = "marc@lamarciana.com";
@@ -28754,7 +28754,7 @@ List of active NixOS maintainers.
     email = "sheng@a64.work";
     github = "wakira";
     githubId = 2338339;
-    keys = [{fingerprint = "47F7 009E 3AE3 1DA7 988E  12E1 8C9B 0A8F C0C0 D862";}];
+    keys = [ { fingerprint = "47F7 009E 3AE3 1DA7 988E  12E1 8C9B 0A8F C0C0 D862"; } ];
   };
   wamirez = {
     email = "wamirez@protonmail.com";
@@ -28822,7 +28822,7 @@ List of active NixOS maintainers.
     matrix = "@weathercold:matrix.org";
     github = "Weathercold";
     githubId = 49368953;
-    keys = [{fingerprint = "D20F C904 A145 8B28 53D8  FBA0 0422 0096 01E4 87FC";}];
+    keys = [ { fingerprint = "D20F C904 A145 8B28 53D8  FBA0 0422 0096 01E4 87FC"; } ];
   };
   WeetHet = {
     name = "WeetHet";
@@ -28859,7 +28859,7 @@ List of active NixOS maintainers.
     github = "welteki";
     githubId = 16267532;
     name = "Han Verstraete";
-    keys = [{fingerprint = "2145 955E 3F5E 0C95 3458  41B5 11F7 BAEA 8567 43FF";}];
+    keys = [ { fingerprint = "2145 955E 3F5E 0C95 3458  41B5 11F7 BAEA 8567 43FF"; } ];
   };
   wenbin-liu = {
     name = "wenbin-liu";
@@ -28902,7 +28902,7 @@ List of active NixOS maintainers.
     email = "wgn@wesnel.dev";
     github = "wesnel";
     githubId = 43357387;
-    keys = [{fingerprint = "F844 80B2 0CA9 D6CC C7F5  2479 A776 D2AD 099E 8BC0";}];
+    keys = [ { fingerprint = "F844 80B2 0CA9 D6CC C7F5  2479 A776 D2AD 099E 8BC0"; } ];
   };
   wetisobe = {
     name = "Martin Woods";
@@ -28958,7 +28958,7 @@ List of active NixOS maintainers.
     github = "WhiteBlackGoose";
     githubId = 31178401;
     name = "WhiteBlackGoose";
-    keys = [{fingerprint = "640B EDDE 9734 310A BFA3  B257 52ED AE6A 3995 AFAB";}];
+    keys = [ { fingerprint = "640B EDDE 9734 310A BFA3  B257 52ED AE6A 3995 AFAB"; } ];
   };
   whiteley = {
     email = "mattwhiteley@gmail.com";
@@ -29007,7 +29007,7 @@ List of active NixOS maintainers.
     email = "sebastian@wild-siena.com";
     github = "wildsebastian";
     githubId = 1215623;
-    keys = [{fingerprint = "DA03 D6C6 3F58 E796 AD26  E99B 366A 2940 479A 06FC";}];
+    keys = [ { fingerprint = "DA03 D6C6 3F58 E796 AD26  E99B 366A 2940 479A 06FC"; } ];
   };
   wilhelmines = {
     email = "mail@aesz.org";
@@ -29051,7 +29051,7 @@ List of active NixOS maintainers.
     github = "spaghetus";
     githubId = 28763739;
     name = "Willow Carlson-Huber";
-    keys = [{fingerprint = "FE21E0981CDFD50ADD086423C21A693BA4693A60";}];
+    keys = [ { fingerprint = "FE21E0981CDFD50ADD086423C21A693BA4693A60"; } ];
   };
   willswats = {
     email = "williamstuwatson@gmail.com";
@@ -29099,7 +29099,7 @@ List of active NixOS maintainers.
     email = "jade@witchof.space";
     github = "witchof0x20";
     githubId = 36118348;
-    keys = [{fingerprint = "69C9 876B 5797 1B2E 11C5  7C39 80A1 F76F C9F9 54AE";}];
+    keys = [ { fingerprint = "69C9 876B 5797 1B2E 11C5  7C39 80A1 F76F C9F9 54AE"; } ];
   };
   wizardlink = {
     name = "wizardlink";
@@ -29177,7 +29177,7 @@ List of active NixOS maintainers.
     email = "walther@technowledgy.de";
     github = "wolfgangwalther";
     githubId = 9132420;
-    keys = [{fingerprint = "F943 A0BC 720C 5BEF 73CD E02D B398 93FA 5F65 CAE1";}];
+    keys = [ { fingerprint = "F943 A0BC 720C 5BEF 73CD E02D B398 93FA 5F65 CAE1"; } ];
   };
   womeier = {
     name = "Wolfgang Meier";
@@ -29196,7 +29196,7 @@ List of active NixOS maintainers.
     github = "workflow";
     githubId = 1276854;
     name = "Florian Peter";
-    keys = [{fingerprint = "C349 3C74 E232 A1EE E005  1678 2457 5DB9 3F6C EC16";}];
+    keys = [ { fingerprint = "C349 3C74 E232 A1EE E005  1678 2457 5DB9 3F6C EC16"; } ];
   };
   worldofpeace = {
     email = "worldofpeace@protonmail.ch";
@@ -29240,9 +29240,9 @@ List of active NixOS maintainers.
     github = "wrbbz";
     githubId = 14261606;
     keys = [
-      {fingerprint = "3724 B33B 0B85 F067 814C  DA30 FC77 0786 0149 E41E";}
-      {fingerprint = "A18D 996A D48C 10E8 B985  A219 B43D 995D 2501 1DFA";}
-      {fingerprint = "34DB 8D31 F782 2B61 FF06  9503 8B5C 43DC 9105 2999";}
+      { fingerprint = "3724 B33B 0B85 F067 814C  DA30 FC77 0786 0149 E41E"; }
+      { fingerprint = "A18D 996A D48C 10E8 B985  A219 B43D 995D 2501 1DFA"; }
+      { fingerprint = "34DB 8D31 F782 2B61 FF06  9503 8B5C 43DC 9105 2999"; }
     ];
   };
   wrmilling = {
@@ -29250,7 +29250,7 @@ List of active NixOS maintainers.
     email = "Winston@Milli.ng";
     github = "wrmilling";
     githubId = 6162814;
-    keys = [{fingerprint = "21E1 6B8D 2EE8 7530 6A6C  9968 D830 77B9 9F8C 6643";}];
+    keys = [ { fingerprint = "21E1 6B8D 2EE8 7530 6A6C  9968 D830 77B9 9F8C 6643"; } ];
   };
   wrvsrx = {
     name = "wrvsrx";
@@ -29379,8 +29379,8 @@ List of active NixOS maintainers.
     github = "xddxdd";
     githubId = 5778879;
     keys = [
-      {fingerprint = "2306 7C13 B6AE BDD7 C0BB  5673 27F3 1700 E751 EC22";}
-      {fingerprint = "B195 E8FB 873E 6020 DCD1  C0C6 B50E C319 385F CB0D";}
+      { fingerprint = "2306 7C13 B6AE BDD7 C0BB  5673 27F3 1700 E751 EC22"; }
+      { fingerprint = "B195 E8FB 873E 6020 DCD1  C0C6 B50E C319 385F CB0D"; }
     ];
     name = "Yuhui Xu";
   };
@@ -29429,7 +29429,7 @@ List of active NixOS maintainers.
   xgwq = {
     name = "XGWQ";
     email = "nixos.xgwq@xnee.net";
-    keys = [{fingerprint = "6489 9EF2 A256 5C04 7426  686C 8337 A748 74EB E129";}];
+    keys = [ { fingerprint = "6489 9EF2 A256 5C04 7426  686C 8337 A748 74EB E129"; } ];
     matrix = "@xgwq:nerdberg.de";
     github = "peterablehmann";
     githubId = 36541313;
@@ -29617,8 +29617,8 @@ List of active NixOS maintainers.
     github = "yavko";
     githubId = 15178513;
     keys = [
-      {fingerprint = "DC05 7015 ECD7 E68A 6426  EFD8 F07D 19A3 2407 F857";}
-      {fingerprint = "2874 581F F832 C9E9 AEC6  8D84 E57B F27C 8BB0 80B0";}
+      { fingerprint = "DC05 7015 ECD7 E68A 6426  EFD8 F07D 19A3 2407 F857"; }
+      { fingerprint = "2874 581F F832 C9E9 AEC6  8D84 E57B F27C 8BB0 80B0"; }
     ];
   };
   yayayayaka = {
@@ -29639,7 +29639,7 @@ List of active NixOS maintainers.
     email = "ydlr@ydlr.io";
     github = "ydlr";
     githubId = 58453832;
-    keys = [{fingerprint = "FD0A C425 9EF5 4084 F99F 9B47 2ACC 9749 7C68 FAD4";}];
+    keys = [ { fingerprint = "FD0A C425 9EF5 4084 F99F 9B47 2ACC 9749 7C68 FAD4"; } ];
   };
   yechielw = {
     name = "Yechiel Worenklein";
@@ -29736,7 +29736,7 @@ List of active NixOS maintainers.
     name = "Yurii Matsiuk";
     github = "ymatsiuk";
     githubId = 24990891;
-    keys = [{fingerprint = "7BB8 84B5 74DA FDB1 E194  ED21 6130 2290 2986 01AA";}];
+    keys = [ { fingerprint = "7BB8 84B5 74DA FDB1 E194  ED21 6130 2290 2986 01AA"; } ];
   };
   ymeister = {
     name = "Yuri Meister";
@@ -29778,7 +29778,7 @@ List of active NixOS maintainers.
     githubId = 38936915;
     name = "Yogansh Sharma";
     keys = [
-      {fingerprint = "D2A8 A906 ACA7 B6D6 575E 9A2F 3A49 5054 6EA6 9E5C";}
+      { fingerprint = "D2A8 A906 ACA7 B6D6 575E 9A2F 3A49 5054 6EA6 9E5C"; }
     ];
   };
   yorickvp = {
@@ -29813,7 +29813,7 @@ List of active NixOS maintainers.
     email = "youwenw@gmail.com";
     github = "youwen5";
     githubId = 38934577;
-    keys = [{fingerprint = "8F5E 6C1A F909 76CA 7102 917A 8656 58ED 1FE6 1EC3";}];
+    keys = [ { fingerprint = "8F5E 6C1A F909 76CA 7102 917A 8656 58ED 1FE6 1EC3"; } ];
   };
   yrashk = {
     email = "yrashk@gmail.com";
@@ -29863,7 +29863,7 @@ List of active NixOS maintainers.
     github = "Yumasi";
     githubId = 24368641;
     name = "Guillaume Pagnoux";
-    keys = [{fingerprint = "85F8 E850 F8F2 F823 F934  535B EC50 6589 9AEA AF4C";}];
+    keys = [ { fingerprint = "85F8 E850 F8F2 F823 F934  535B EC50 6589 9AEA AF4C"; } ];
   };
   yunfachi = {
     email = "yunfachi@gmail.com";
@@ -29912,7 +29912,7 @@ List of active NixOS maintainers.
     github = "90-008";
     githubId = 19897088;
     name = "Yusuf Bera Ertan";
-    keys = [{fingerprint = "9270 66BD 8125 A45B 4AC4 0326 6180 7181 F60E FCB2";}];
+    keys = [ { fingerprint = "9270 66BD 8125 A45B 4AC4 0326 6180 7181 F60E FCB2"; } ];
   };
   yusuf-duran = {
     github = "postgnostic";
@@ -29929,7 +29929,7 @@ List of active NixOS maintainers.
     email = "yvan@sraka.xyz";
     github = "yvan-sraka";
     githubId = 705213;
-    keys = [{fingerprint = "FE9A 953C 97E4 54FE 6598  BFDD A4FB 3EAA 6F45 2379";}];
+    keys = [ { fingerprint = "FE9A 953C 97E4 54FE 6598  BFDD A4FB 3EAA 6F45 2379"; } ];
     matrix = "@/yvan:matrix.org";
     name = "Yvan Sraka";
   };
@@ -29950,7 +29950,7 @@ List of active NixOS maintainers.
     github = "yzx9";
     githubId = 41458459;
     name = "Zexin Yuan";
-    keys = [{fingerprint = "FE16 B281 90EF 6C3F F661  6441 C2DD 1916 FE47 1BE2";}];
+    keys = [ { fingerprint = "FE16 B281 90EF 6C3F F661  6441 C2DD 1916 FE47 1BE2"; } ];
   };
   zacharyarnaise = {
     name = "Zachary Arnaise";
@@ -30041,7 +30041,7 @@ List of active NixOS maintainers.
     email = "zane@zanevaniperen.com";
     github = "vs49688";
     githubId = 4423262;
-    keys = [{fingerprint = "61AE D40F 368B 6F26 9DAE  3892 6861 6B2D 8AC4 DCC5";}];
+    keys = [ { fingerprint = "61AE D40F 368B 6F26 9DAE  3892 6861 6B2D 8AC4 DCC5"; } ];
   };
   zaninime = {
     email = "francesco@zanini.me";
@@ -30071,7 +30071,7 @@ List of active NixOS maintainers.
     email = "maxis1191@gmail.com";
     github = "mourogurt";
     githubId = 4152680;
-    keys = [{fingerprint = "51BB 531F 219E 43C6 66E6  DD65 C4AD 9641 7F72 5D42";}];
+    keys = [ { fingerprint = "51BB 531F 219E 43C6 66E6  DD65 C4AD 9641 7F72 5D42"; } ];
     matrix = "@zatm8:zinzaguras.ru";
     name = "ZatM8";
   };
@@ -30105,7 +30105,7 @@ List of active NixOS maintainers.
     email = "zacc@ztdp.ca";
     github = "zedseven";
     githubId = 25164338;
-    keys = [{fingerprint = "065A 0A98 FE61 E1C1 41B0  AFE7 64FA BC62 F457 2875";}];
+    keys = [ { fingerprint = "065A 0A98 FE61 E1C1 41B0  AFE7 64FA BC62 F457 2875"; } ];
   };
   zelkourban = {
     name = "zelkourban";
@@ -30124,7 +30124,7 @@ List of active NixOS maintainers.
     email = "i@zenithal.me";
     github = "ZenithalHourlyRate";
     githubId = 19512674;
-    keys = [{fingerprint = "1127 F188 280A E312 3619  3329 87E1 7EEF 9B18 B6C9";}];
+    keys = [ { fingerprint = "1127 F188 280A E312 3619  3329 87E1 7EEF 9B18 B6C9"; } ];
   };
   zeorin = {
     name = "Xandor Schiefer";
@@ -30132,14 +30132,14 @@ List of active NixOS maintainers.
     matrix = "@zeorin:matrix.org";
     github = "zeorin";
     githubId = 1187078;
-    keys = [{fingerprint = "863F 093A CF82 D2C8 6FD7  FB74 5E1C 0971 FE4F 665A";}];
+    keys = [ { fingerprint = "863F 093A CF82 D2C8 6FD7  FB74 5E1C 0971 FE4F 665A"; } ];
   };
   zeratax = {
     email = "mail@zera.tax";
     github = "zeratax";
     githubId = 5024958;
     name = "Jona Abdinghoff";
-    keys = [{fingerprint = "44F7 B797 9D3A 27B1 89E0  841E 8333 735E 784D F9D4";}];
+    keys = [ { fingerprint = "44F7 B797 9D3A 27B1 89E0  841E 8333 735E 784D F9D4"; } ];
   };
   zeri = {
     name = "zeri";
@@ -30166,8 +30166,8 @@ List of active NixOS maintainers.
     githubId = 11222441;
     name = "Zev Isert";
     keys = [
-      {fingerprint = "BBA2 3AB2 60EA 8DD3 9889  F234 C530 8063 6561 2531";}
-      {fingerprint = "897B 6DF1 D6FC 152C 9347  486D 042F 1F94 C62D DB03";}
+      { fingerprint = "BBA2 3AB2 60EA 8DD3 9889  F234 C530 8063 6561 2531"; }
+      { fingerprint = "897B 6DF1 D6FC 152C 9347  486D 042F 1F94 C62D DB03"; }
     ];
   };
   zfnmxt = {
@@ -30236,8 +30236,8 @@ List of active NixOS maintainers.
     matrix = "@zimward:zimward.moe";
     email = "zimward@zimward.moe";
     keys = [
-      {fingerprint = "CBF7 FA5E F4B5 8B68 5977  3E3E 4CAC 61D6 A482 FCD9";}
-      {fingerprint = "E22F 760E E074 E57A 21CB  1733 8DD2 9BB5 2C25 EA09";}
+      { fingerprint = "CBF7 FA5E F4B5 8B68 5977  3E3E 4CAC 61D6 A482 FCD9"; }
+      { fingerprint = "E22F 760E E074 E57A 21CB  1733 8DD2 9BB5 2C25 EA09"; }
     ];
   };
   Zirconium419122 = {
@@ -30294,7 +30294,7 @@ List of active NixOS maintainers.
     githubId = 44469426;
     name = "Zoey de Souza Pessanha";
     email = "zoey.spessanha@outlook.com";
-    keys = [{fingerprint = "EAA1 51DB 472B 0122 109A  CB17 1E1E 889C DBD6 A315";}];
+    keys = [ { fingerprint = "EAA1 51DB 472B 0122 109A  CB17 1E1E 889C DBD6 A315"; } ];
   };
   zohl = {
     email = "zohl@fmap.me";
