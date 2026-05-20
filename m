From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openclaw: 2026.5.7 -> 2026.5.12
Date: Wed, 20 May 2026 20:24:47 +0000
Message-ID: <521248.c4502357092@nixpkgs.nixlore.dev>
In-Reply-To: <521248@nixpkgs.nixlore.dev>
References: <521248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521248#issuecomment-4502357092
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(from before the fix)

# Comparing `/nix/store/gfkzxi493hxbyv8k8pnah2layncczap4-openclaw-pnpm-deps` & `/nix/store/jcdjam1aw34ljrwh2f0irzb8zva9yfki-openclaw-pnpm-deps`

## Comparing `/nix/store/gfkzxi493hxbyv8k8pnah2layncczap4-openclaw-pnpm-deps/pnpm-store.tar.zst` & `/nix/store/jcdjam1aw34ljrwh2f0irzb8zva9yfki-openclaw-pnpm-deps/pnpm-store.tar.zst`

### pnpm-store.tar

#### ./v11/index.db

 * *Format-specific differences are supported for SQLite databases but no file-specific differences were detected; falling back to a binary diff. file(1) reports: SQLite 3.x database, last written using SQLite version 3051002, writer version 2, read version 2, file counter 4, database pages 4195, cookie 0x3, schema 4, UTF-8, version-valid-for 4*

```diff
@@ -1,13 +1,13 @@
 00000000: 5351 4c69 7465 2066 6f72 6d61 7420 3300  SQLite format 3.
-00000010: 1000 0202 0040 2020 0000 0004 0000 1063  .....@  .......c
+00000010: 1000 0202 0040 2020 0000 0003 0000 1063  .....@  .......c
 00000020: 0000 0000 0000 0000 0000 0003 0000 0004  ................
 00000030: 0000 0000 0000 0000 0000 0001 0000 0000  ................
 00000040: 0000 0000 0000 0000 0000 0000 0000 0000  ................
-00000050: 0000 0000 0000 0000 0000 0000 0000 0004  ................
+00000050: 0000 0000 0000 0000 0000 0000 0000 0003  ................
 00000060: 002e 8dfa 0d00 0000 020f 1100 0f5e 0f11  .............^..
 00000070: 0000 0000 0000 0000 0000 0000 0000 0000  ................
 00000080: 0000 0000 0000 0000 0000 0000 0000 0000  ................
 00000090: 0000 0000 0000 0000 0000 0000 0000 0000  ................
 000000a0: 0000 0000 0000 0000 0000 0000 0000 0000  ................
 000000b0: 0000 0000 0000 0000 0000 0000 0000 0000  ................
 000000c0: 0000 0000 0000 0000 0000 0000 0000 0000  ................
```

### stat {}

```diff
@@ -1,7 +1,7 @@
 
-  Size: 2872134996	Blocks: 5613133    IO Block: 131072 regular file
+  Size: 2872134995	Blocks: 5613127    IO Block: 131072 regular file
 Device: 0,74	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/    root)
 
 Modify: 1970-01-01 00:00:01.000000000 +0000
```


(deploy-main)
