From: "davidak" <git@davidak.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/README: add section about fake user data
Date: Wed, 12 Aug 2026 06:32:56 +0000
Message-ID: <551757.patch.9a7d05409bcd@nixpkgs.nixlore.dev>
In-Reply-To: <551757@nixpkgs.nixlore.dev>
References: <551757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551757/commits/9a7d05409bcd02ac94b1f8e9dd57ef4263e63d98
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied grammar fix by Gavin John.
---
 pkgs/README.md | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/README.md b/pkgs/README.md
index e204ac139b25..93a1fa93b0b2 100644
--- a/pkgs/README.md
+++ b/pkgs/README.md
@@ -598,6 +598,24 @@ Examples going from bad to best practices:
 >
 > Pushing large amounts of auto generated commits into forks is a practical vector for a denial-of-service attack, and was already [demonstrated against GitHub Actions Beta](https://blog.teddykatz.com/2019/11/12/github-actions-dos.html).
 
+### Using fake user data for download
+
+Some software downloads require user data, such as name or address. When possible, the following data should be used:
+
+```
+First Name: NixOS
+Last Name: Linux
+Email: someone@nixos.org
+Phone: +31 71 452 5670
+Country: Netherlands
+State/Province: Province of Utrecht
+Postcode: 3584CX
+City: Utrecht
+Address: Heidelberglaan 200
+```
+
+This fake data is inspired by the origin of the NixOS project which was started in 2003 as a research project at Utrecht University.
+
 ## Patches
 
 Sometimes, changes are needed to the source to allow building a derivation in nixpkgs, or to get earlier access to an upstream fix or improvement.
