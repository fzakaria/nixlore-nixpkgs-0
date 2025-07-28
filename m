From: "lpulley" <lpulley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rsa: 4.9 -> 4.9.1
Date: Mon, 28 Jul 2025 01:22:26 +0000
Message-ID: <428959.c3124907770@nixpkgs.nixlore.dev>
In-Reply-To: <428959@nixpkgs.nixlore.dev>
References: <428959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428959#issuecomment-3124907770
X-GitHub-Login: lpulley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Extracting the 4.9 wheel to `rsa-4.9` and the 4.9.1 wheel to `rsa-4.9.1` reveals only:

`diff --strip-trailing-cr -U0 -r rsa-4.9 rsa-4.9.1`

```diff
diff --strip-trailing-cr -U0 -r rsa-4.9/rsa/__init__.py rsa-4.9.1/rsa/__init__.py
--- rsa-4.9/rsa/__init__.py	1980-01-01 00:00:00.000000000 -0600
+++ rsa-4.9.1/rsa/__init__.py	2016-01-01 00:00:00.000000000 -0600
@@ -38,2 +38,2 @@
-__date__ = "2022-07-20"
-__version__ = "4.9"
+__date__ = "2025-04-16"
+__version__ = "4.9.1"
```

and (for completeness)

```
Only in rsa-4.9.1: rsa-4.9.1.dist-info
Only in rsa-4.9: rsa-4.9.dist-info
```

so I think this should be pretty straightforward...
