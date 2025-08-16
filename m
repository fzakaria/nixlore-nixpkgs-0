From: "ners" <ners@gmx.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] jetbrains: 2025.1.2.1 -> 2025.2.2
Date: Sat, 16 Aug 2025 10:42:48 +0000
Message-ID: <434197.patch.6d48055c4d78@nixpkgs.nixlore.dev>
In-Reply-To: <434197@nixpkgs.nixlore.dev>
References: <434197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434197/commits/6d48055c4d782899b54abd3a91dfa5e22dd09a43
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jetbrains.datagrip: 2025.2.1 -> 2025.2.2
jetbrains.dataspell: 2025.1.2.1 -> 2025.2
jetbrains.goland: 2025.2 -> 2025.2.0.1
jetbrains.pycharm-community: 2025.2 -> 2025.2.0.1
jetbrains.pycharm-professional: 2025.2 -> 2025.2.0.1
jetbrains.rider: 2025.1.5 -> 2025.2
---
 .../editors/jetbrains/bin/versions.json       | 192 +++++++++---------
 1 file changed, 96 insertions(+), 96 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/bin/versions.json b/pkgs/applications/editors/jetbrains/bin/versions.json
index 2bf5d6f48a31..ea75e9495906 100644
--- a/pkgs/applications/editors/jetbrains/bin/versions.json
+++ b/pkgs/applications/editors/jetbrains/bin/versions.json
@@ -19,18 +19,18 @@
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}.tar.gz",
-      "version": "2025.2.1",
-      "sha256": "1a0dea8a82920818e40b552950e90caf39bcf6ca9ae4e973a1d49e7db0498ecc",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2025.2.1.tar.gz",
-      "build_number": "252.23892.464"
+      "version": "2025.2.2",
+      "sha256": "59c793fabaa3ae6563c3118939c069f8baddb1bab489bccd7acddd0cf17de107",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2025.2.2.tar.gz",
+      "build_number": "252.25557.34"
     },
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
       "url-template": "https://download.jetbrains.com/python/dataspell-{version}.tar.gz",
-      "version": "2025.1.2.1",
-      "sha256": "1759516154a989ad1bcbc0e0cc29eb7b50c5c96b910c1a8926ae87ea5aa07ea6",
-      "url": "https://download.jetbrains.com/python/dataspell-2025.1.2.1.tar.gz",
-      "build_number": "251.26927.91"
+      "version": "2025.2",
+      "sha256": "fd37e488b990e3e395a12c3ebbdb2b4df87c58eb9bb6c82fd38a0322b5c2fb2b",
+      "url": "https://download.jetbrains.com/python/dataspell-2025.2.tar.gz",
+      "build_number": "252.23892.514"
     },
     "gateway": {
       "update-channel": "Gateway RELEASE",
@@ -43,10 +43,10 @@
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}.tar.gz",
-      "version": "2025.2",
-      "sha256": "d285c10055af9002db8c913557535ba46e3158c5733b236add3d71f93873e85a",
-      "url": "https://download.jetbrains.com/go/goland-2025.2.tar.gz",
-      "build_number": "252.23892.449"
+      "version": "2025.2.0.1",
+      "sha256": "6a835b97bfa86938b45c902f3aad8b3c9c5265840473404c1d664149b0bd7434",
+      "url": "https://download.jetbrains.com/go/goland-2025.2.0.1.tar.gz",
+      "build_number": "252.23892.530"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
@@ -84,26 +84,26 @@
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}.tar.gz",
-      "version": "2025.2",
-      "sha256": "356dc81511bbd361c7f106fda8597503c6b9797d36a3a04434bbf0ec35a02434",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2025.2.tar.gz",
-      "build_number": "252.23892.439"
+      "version": "2025.2.0.1",
+      "sha256": "2b95c6169c6f9bb00657e24cecdad23281c423b661918c09781894f3508f8672",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2025.2.0.1.tar.gz",
+      "build_number": "252.23892.515"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}.tar.gz",
-      "version": "2025.2",
-      "sha256": "bc3fbb31ea10e171686b9be8734051382233748502f124393c52848aefe97b32",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.2.tar.gz",
-      "build_number": "252.23892.439"
+      "version": "2025.2.0.1",
+      "sha256": "555a20eb9a695f52430fc3ef1b43c229186df5bf1c8962de55db0ef7eb308fb4",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.2.0.1.tar.gz",
+      "build_number": "252.23892.515"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.tar.gz",
-      "version": "2025.1.5",
-      "sha256": "b10e21b764e504e33468ee93885fee1102c0b96bd628d1d7c0a19ce6e83910d6",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.1.5.tar.gz",
-      "build_number": "251.27812.87"
+      "version": "2025.2",
+      "sha256": "661d5e8fc12e6373e7a84ee197aa755d77c2e3fe0246284c79bc20682d39d309",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.2.tar.gz",
+      "build_number": "252.23892.524"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
@@ -158,18 +158,18 @@
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}-aarch64.tar.gz",
-      "version": "2025.2.1",
-      "sha256": "da21f165bce024ed6e99275350da41fa49e8ac51a47da50ed7a1e104edc06aa0",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2025.2.1-aarch64.tar.gz",
-      "build_number": "252.23892.464"
+      "version": "2025.2.2",
+      "sha256": "cb5a8e32343f56bb33721edb8488d74198a5a9b738610a0ed97c0e0a636910fe",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2025.2.2-aarch64.tar.gz",
+      "build_number": "252.25557.34"
     },
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
       "url-template": "https://download.jetbrains.com/python/dataspell-{version}-aarch64.tar.gz",
-      "version": "2025.1.2.1",
-      "sha256": "a982a7e8d5b1c293b68983be792a60a885567e9af825e0fce4b2a4b6ac30c9ae",
-      "url": "https://download.jetbrains.com/python/dataspell-2025.1.2.1-aarch64.tar.gz",
-      "build_number": "251.26927.91"
+      "version": "2025.2",
+      "sha256": "3c4261682f54a283ce693315dde5f2a472fec91887cf37b8c6b87c73ce245d2c",
+      "url": "https://download.jetbrains.com/python/dataspell-2025.2-aarch64.tar.gz",
+      "build_number": "252.23892.514"
     },
     "gateway": {
       "update-channel": "Gateway RELEASE",
@@ -182,10 +182,10 @@
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}-aarch64.tar.gz",
-      "version": "2025.2",
-      "sha256": "99a5f3e0455fddf62ce92644cb53906e4600da6d2d2dad89164c594c31faa157",
-      "url": "https://download.jetbrains.com/go/goland-2025.2-aarch64.tar.gz",
-      "build_number": "252.23892.449"
+      "version": "2025.2.0.1",
+      "sha256": "377439d9cae41631624c848c61fcb91f1034c6997582346388d8d9f806b6e72f",
+      "url": "https://download.jetbrains.com/go/goland-2025.2.0.1-aarch64.tar.gz",
+      "build_number": "252.23892.530"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
@@ -223,26 +223,26 @@
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}-aarch64.tar.gz",
-      "version": "2025.2",
-      "sha256": "2aab469f976c4aa7d6686c8cc81d647960a9496ea2f3aed01f1c09448b443efb",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2025.2-aarch64.tar.gz",
-      "build_number": "252.23892.439"
+      "version": "2025.2.0.1",
+      "sha256": "820f8f1a749d2544a4e4511ff23e8b55f3fe5faa4e0b715ba44999f784c5ac94",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2025.2.0.1-aarch64.tar.gz",
+      "build_number": "252.23892.515"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}-aarch64.tar.gz",
-      "version": "2025.2",
-      "sha256": "27a88a70b8c97be56cdc759cdd7612e55156d67c8bed5a5e23a5af42776bade9",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.2-aarch64.tar.gz",
-      "build_number": "252.23892.439"
+      "version": "2025.2.0.1",
+      "sha256": "d5a00d4774ad5861fad457494b644bb0ee4c6017f1f6c881da4afd23b44fdaf7",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.2.0.1-aarch64.tar.gz",
+      "build_number": "252.23892.515"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}-aarch64.tar.gz",
-      "version": "2025.1.5",
-      "sha256": "15b70a589a0827c6408e15eb8e20dfc2e378df66bb528514a577eeae22079553",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.1.5-aarch64.tar.gz",
-      "build_number": "251.27812.87"
+      "version": "2025.2",
+      "sha256": "19b8c6322aac489888afe9eea81dcb6a114b4cc75d525ee3ea8a86899c6b42c7",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.2-aarch64.tar.gz",
+      "build_number": "252.23892.524"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
@@ -297,18 +297,18 @@
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}.dmg",
-      "version": "2025.2.1",
-      "sha256": "e6c7fd2777ec7f621fa08b6d2d599c84b765d94be9d2b7a62f840ea6253cb9fe",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2025.2.1.dmg",
-      "build_number": "252.23892.464"
+      "version": "2025.2.2",
+      "sha256": "7e3993f6fbf4254e81ce7b19fd173ac6a3f93a7d60b4d897f3fd73136ff7dc2e",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2025.2.2.dmg",
+      "build_number": "252.25557.34"
     },
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
       "url-template": "https://download.jetbrains.com/python/dataspell-{version}.dmg",
-      "version": "2025.1.2.1",
-      "sha256": "21915425a004b9148ab5fb634ab919d328a692847f3229bcd060fc46c2b91e76",
-      "url": "https://download.jetbrains.com/python/dataspell-2025.1.2.1.dmg",
-      "build_number": "251.26927.91"
+      "version": "2025.2",
+      "sha256": "36bd810a0ab4fab0edcc135ef472a731f55c25af80d40b1e6d36a833302d525c",
+      "url": "https://download.jetbrains.com/python/dataspell-2025.2.dmg",
+      "build_number": "252.23892.514"
     },
     "gateway": {
       "update-channel": "Gateway RELEASE",
@@ -321,10 +321,10 @@
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}.dmg",
-      "version": "2025.2",
-      "sha256": "c42e150a88b9d9ef033a7ff3678eb891408668afe83179d4f678bb674dc8e424",
-      "url": "https://download.jetbrains.com/go/goland-2025.2.dmg",
-      "build_number": "252.23892.449"
+      "version": "2025.2.0.1",
+      "sha256": "67056fa41a9e72b0d0a268f648d3dae6ba0304beae8883cf97bf95ab875195cd",
+      "url": "https://download.jetbrains.com/go/goland-2025.2.0.1.dmg",
+      "build_number": "252.23892.530"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
@@ -362,26 +362,26 @@
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}.dmg",
-      "version": "2025.2",
-      "sha256": "ee808240caab0d50932fe25cd3d93aeeb8a531bfbc5b034f0eff72716c3eb6a5",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2025.2.dmg",
-      "build_number": "252.23892.439"
+      "version": "2025.2.0.1",
+      "sha256": "0fa4e9c93bcb1f0d56dd7faecbb01b38d3c07fbbcf4fc8c0ad4dc5dc2f15b5a9",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2025.2.0.1.dmg",
+      "build_number": "252.23892.515"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}.dmg",
-      "version": "2025.2",
-      "sha256": "66c6ae1e9e6531bc87f7527221d06647ce18fea15484ad9f371cc51f99a271a0",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.2.dmg",
-      "build_number": "252.23892.439"
+      "version": "2025.2.0.1",
+      "sha256": "440e613cc7e9d02ea27c921168b27a120e0eed5d084d878a6e7f9af3c874ac1a",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.2.0.1.dmg",
+      "build_number": "252.23892.515"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.dmg",
-      "version": "2025.1.5",
-      "sha256": "ed39b7f3770bb186014e8cdd6e314b4dfbb0f90e8d24be8b175fbf71ef7957ac",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.1.5.dmg",
-      "build_number": "251.27812.87"
+      "version": "2025.2",
+      "sha256": "c03da6f4c519e1c697ada502f43d1152e41614262970cbbf4df15d2f470658f3",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.2.dmg",
+      "build_number": "252.23892.524"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
@@ -436,18 +436,18 @@
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}-aarch64.dmg",
-      "version": "2025.2.1",
-      "sha256": "865a887cc89076eac601bc073e74d6cb1b5711aaf8f4c39a2f7bd18648d9cc6e",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2025.2.1-aarch64.dmg",
-      "build_number": "252.23892.464"
+      "version": "2025.2.2",
+      "sha256": "eec04b3602062cf5dd6be20b0c77ce4a384c0727bd43403d1eb9646b268439f6",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2025.2.2-aarch64.dmg",
+      "build_number": "252.25557.34"
     },
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
       "url-template": "https://download.jetbrains.com/python/dataspell-{version}-aarch64.dmg",
-      "version": "2025.1.2.1",
-      "sha256": "97588c238523b2c492a322a0751173f908f31eb27e0d38f81dd51f670690a9a5",
-      "url": "https://download.jetbrains.com/python/dataspell-2025.1.2.1-aarch64.dmg",
-      "build_number": "251.26927.91"
+      "version": "2025.2",
+      "sha256": "484c6889a929c3ec572711164600ad93c927b57a3487636d672db77a1e9483f5",
+      "url": "https://download.jetbrains.com/python/dataspell-2025.2-aarch64.dmg",
+      "build_number": "252.23892.514"
     },
     "gateway": {
       "update-channel": "Gateway RELEASE",
@@ -460,10 +460,10 @@
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}-aarch64.dmg",
-      "version": "2025.2",
-      "sha256": "043600466d739338b9d24a472547b3d7133505165032459e9fe6f913b6920eac",
-      "url": "https://download.jetbrains.com/go/goland-2025.2-aarch64.dmg",
-      "build_number": "252.23892.449"
+      "version": "2025.2.0.1",
+      "sha256": "e35b7f2ec7e63c0c348e172ddf10410ff108189c4a4a1e4dcfc75c757908b12b",
+      "url": "https://download.jetbrains.com/go/goland-2025.2.0.1-aarch64.dmg",
+      "build_number": "252.23892.530"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
@@ -501,26 +501,26 @@
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}-aarch64.dmg",
-      "version": "2025.2",
-      "sha256": "9fd11b6e5fe28d5e3cac86cac554b4e04f775254d141f3c7ec07ee9801ce8a00",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2025.2-aarch64.dmg",
-      "build_number": "252.23892.439"
+      "version": "2025.2.0.1",
+      "sha256": "acdbfd143a7da358cbd9b1410eff8763f9650c58f9a976d80a9aa8977f358e00",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2025.2.0.1-aarch64.dmg",
+      "build_number": "252.23892.515"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}-aarch64.dmg",
-      "version": "2025.2",
-      "sha256": "54b761294795146c575a22ea5d53bc7c0a05ab906836b544ff6b830b4b79b41b",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.2-aarch64.dmg",
-      "build_number": "252.23892.439"
+      "version": "2025.2.0.1",
+      "sha256": "9d3265dd828c45681ba608ee2325b3b560396b7048290d7c69714cbc99e86fd7",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.2.0.1-aarch64.dmg",
+      "build_number": "252.23892.515"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}-aarch64.dmg",
-      "version": "2025.1.5",
-      "sha256": "74decd2d7fb0ee97587e9de165b1630bac8a9ba8ad55aa8a64e9c5e173551adb",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.1.5-aarch64.dmg",
-      "build_number": "251.27812.87"
+      "version": "2025.2",
+      "sha256": "ec385a005fb740e6b12a5232ae57c7d189b3d32ac4813734b04d4257421368a3",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.2-aarch64.dmg",
+      "build_number": "252.23892.524"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
