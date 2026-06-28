From: "snoweuph" <snoweuph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nixos/opencloud:_6.2_=E2=86=92_7.0_silently_breaks_existing?= =?utf-8?q?_installs_(missing_sharing.service=5Faccount_in_opencloud.yaml)?=
Date: Sun, 28 Jun 2026 19:13:03 +0000
Message-ID: <523669.c4827117971@nixpkgs.nixlore.dev>
In-Reply-To: <523669@nixpkgs.nixlore.dev>
References: <523669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523669#issuecomment-4827117971
X-GitHub-Login: snoweuph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just updated my nixpkgs (26.05 -> 26.05) and was suddenly hit with this bug


```diff
       "locked": {
-        "lastModified": 1780902259,
+        "lastModified": 1782535326,
-        "narHash": "sha256-q8yYEC5f1mFlQO9RGna4LTc9QrcvWunX6FYp83munkQ=",
+        "narHash": "sha256-ZeRxu4yn6shd3SNF5ZUQb4r7BaVo1zBKMjRhfoNSBmw=",
         "owner": "nixos",
         "repo": "nixpkgs",
-        "rev": "bd0ff2d3eac24699c3664d5966b9ef36f388e2ca",
+        "rev": "714a5f8c4ead6b31148d829288440ed033ccc041",
         "type": "github"
       },
```
