From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/README.md: clarify maintainer removal
Date: Wed, 27 Aug 2025 14:21:46 +0000
Message-ID: <437434.c3228415380@nixpkgs.nixlore.dev>
In-Reply-To: <437434@nixpkgs.nixlore.dev>
References: <437434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437434#issuecomment-3228415380
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the difference comes down to

```patch
diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 23bb14820650..30e9e5809da9 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1,5 +1,5 @@
 /*
-  List of NixOS maintainers.
+  List of active NixOS maintainers.
    ```nix
    handle = {
      # Required
```
