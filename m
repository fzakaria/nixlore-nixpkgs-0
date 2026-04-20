From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] radare2: 6.1.2 -> 6.1.4 , add updateScript, versionCheckHook
Date: Mon, 20 Apr 2026 07:44:26 +0000
Message-ID: <511014.c4278748366@nixpkgs.nixlore.dev>
In-Reply-To: <511014@nixpkgs.nixlore.dev>
References: <511014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511014#issuecomment-4278748366
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tested by resetting to previous HEAD:
```
~/nixpkgs pkgs/development/tools/analysis/radare2/update.sh
Latest radare2 version: 6.1.4
Current radare2 version: 6.1.2
Updating main source to 6.1.4...
  New main hash: sha256-3MwBtjR3XQMhbJHnD30OVedUEKcje5jDPszNynkGCT8=
Checking subproject binaryninja...
  binaryninja is unchanged at ba13f6ec7d0ce9a18a03a1c895fb72d18e03014a
Checking subproject sdb...
  sdb is unchanged at 2.4.2
Checking subproject qjs...
  Updating qjs: e2b100e8c5fa7131e9fb22b8a0e9ca0f16eb9892 -> 3087a2ce5bcb66cc1fcd9f34d3e5ce3bd43a67d9
  New hash: sha256-Z6DUe/W1+3SYPRPCiL3oNL5ovXCsW3dsFuGkA9WF3W4=
Update iaito to follow new radare2 version '6.1.4'
Using provided iaito version: 6.1.4
Current iaito version: 6.1.0
Updating main source to 6.1.4...
  New main hash: sha256-HKh5D96Dwo6YttWcOMlFy4H9OS3FbQvQ5RK+aOY4V5s=
Updating iaito-translations to latest master...
  Latest translations rev: e66b3a962a7fc7dfd730764180011ecffbb206bf
  Current translations rev: e66b3a962a7fc7dfd730764180011ecffbb206bf
  Translations unchanged
Update complete. Please verify with: nix build .#iaito
iaito updated to 6.1.4
Update complete. Please verify with: nix build .#radare2 .#iaito
```
