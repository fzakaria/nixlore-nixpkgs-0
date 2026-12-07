From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] linux: switch to sri hashes
Date: Mon, 07 Dec 2026 12:24:07 +0000
Message-ID: <598741.patch.c5f72abc540e@nixpkgs.nixlore.dev>
In-Reply-To: <598741@nixpkgs.nixlore.dev>
References: <598741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598741/commits/c5f72abc540e5e4a5a14d72861fbc76928c96eef
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ff7d9a84fb741ac7a6993c19468c8e5e92499fce)
---
 pkgs/os-specific/linux/kernel/kernels-org.json | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/kernels-org.json b/pkgs/os-specific/linux/kernel/kernels-org.json
index b5987b426d94..f9e69cdff279 100644
--- a/pkgs/os-specific/linux/kernel/kernels-org.json
+++ b/pkgs/os-specific/linux/kernel/kernels-org.json
@@ -1,32 +1,32 @@
 {
     "testing": {
         "version": "7.4-rc6",
-        "hash": "sha256:15ncv8l33yhgjasy2z9fmfii03g89xq8hm5q35p39118zzqj8k5c",
+        "hash": "sha256-rEwk8f8ohDRuGbhUiHBP6A0Qo6sufeG1kg/6MSjazJY=",
         "lts": false
     },
     "6.1": {
         "version": "6.1.194",
-        "hash": "sha256:0nqmmfiknck9ki3810hh6zqlvwqn3fvh6m52n9fd2nxmbgg1p6nq",
+        "hash": "sha256-2Job3lu1W9FcsqJUA7cbFvNN8TcQgoBGnGkyO6OrFVs=",
         "lts": true
     },
     "6.6": {
         "version": "6.6.164",
-        "hash": "sha256:1a8s268m0bqfqyjhz6p9ngnb2d7sqjrgg07qdqxmcmza7gx6yczc",
+        "hash": "sha256-7DNv+jvqV1Y7bviA97LE+jSx7LPpmg+lxw4vUJERGqk=",
         "lts": true
     },
     "6.12": {
         "version": "6.12.121",
-        "hash": "sha256:0216ss2ix8p8zmx6ijjj73h8xi0b24710qj7bkfi8h7cwq920bbv",
+        "hash": "sha256-ey0gEubsQBTdXEdiEA4RC8SO4DhSymh6/eiiHoXWJgg=",
         "lts": true
     },
     "6.18": {
         "version": "6.18.67",
-        "hash": "sha256:0k55l31lvh9rbx3aw6bz3gqfbf1kcccgbd8md4zibj4qj75sw0ai",
+        "hash": "sha256-UQGuy5GYyBU/aRW19RhjM7jl8Bt/Ga5GXznBTcOgpUw=",
         "lts": true
     },
     "7.3": {
         "version": "7.3.8",
-        "hash": "sha256:1v1fwbh6496fh6b10q4zi7vlmb3zj32lq54i1yr1p5y9gvriiqcj",
+        "hash": "sha256-kuEY837JlxuyD5EUTMWQf6xK94mfYBCWgc4kYuDiLuw=",
         "lts": false
     }
 }
