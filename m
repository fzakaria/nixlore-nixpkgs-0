From: "MultisampledNight" <contact@multisamplednight.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.licenses: add a few urls
Date: Tue, 02 Sep 2025 21:12:35 +0000
Message-ID: <439719.patch.b5adf866292d@nixpkgs.nixlore.dev>
In-Reply-To: <439719@nixpkgs.nixlore.dev>
References: <439719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439719/commits/b5adf866292dc3fd21d9389e1f4520838caa02cb
X-GitHub-Login: MultisampledNight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More direct links allow finding the context more easily.
---
 lib/licenses.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 4e42b57a4b13..c1fc3614fa26 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -77,6 +77,7 @@ lib.mapAttrs mkLicense (
     afl3 = {
       spdxId = "AFL-3.0";
       fullName = "Academic Free License v3.0";
+      url = "https://rosenlaw.com/OSL3.0-explained.htm";
     };
 
     agpl3Only = {
@@ -130,11 +131,13 @@ lib.mapAttrs mkLicense (
     apple-psl20 = {
       spdxId = "APSL-2.0";
       fullName = "Apple Public Source License 2.0";
+      url = "https://opensource.apple.com/apsl/";
     };
 
     arphicpl = {
       spdxId = "Arphic-1999";
       fullName = "Arphic Public License";
+      url = "https://ftp.gnu.org/gnu/non-gnu/chinese-fonts-truetype/LICENSE";
     };
 
     artistic1 = {
@@ -150,11 +153,13 @@ lib.mapAttrs mkLicense (
     artistic2 = {
       spdxId = "Artistic-2.0";
       fullName = "Artistic License 2.0";
+      url = "https://www.perlfoundation.org/artistic-license-20.html";
     };
 
     asl20 = {
       spdxId = "Apache-2.0";
       fullName = "Apache License 2.0";
+      url = "https://www.apache.org/licenses/LICENSE-2.0";
     };
 
     bitstreamVera = {
@@ -180,6 +185,7 @@ lib.mapAttrs mkLicense (
     boost = {
       spdxId = "BSL-1.0";
       fullName = "Boost Software License 1.0";
+      url = "https://www.boost.org/LICENSE_1_0.txt";
     };
 
     beerware = {
@@ -190,6 +196,7 @@ lib.mapAttrs mkLicense (
     blueOak100 = {
       spdxId = "BlueOak-1.0.0";
       fullName = "Blue Oak Model License 1.0.0";
+      url = "https://blueoakcouncil.org/license/1.0.0";
     };
 
     bsd0 = {
@@ -1143,6 +1150,7 @@ lib.mapAttrs mkLicense (
     parity70 = {
       spdxId = "Parity-7.0.0";
       fullName = "Parity Public License 7.0.0";
+      url = "https://paritylicense.com/versions/7.0.0";
     };
 
     php301 = {
