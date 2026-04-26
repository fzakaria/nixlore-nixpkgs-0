From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] plover: fix crashes, move to `python3Packages`, and expose under pkgs/by-name
Date: Sun, 26 Apr 2026 16:45:29 +0000
Message-ID: <512484.c4322510132@nixpkgs.nixlore.dev>
In-Reply-To: <512484@nixpkgs.nixlore.dev>
References: <512484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512484#issuecomment-4322510132
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-512484-to-release-25.11 origin/release-25.11
cd .worktree/backport-512484-to-release-25.11
git switch --create backport-512484-to-release-25.11
git cherry-pick -x 3603c9b403333304be83769edb0c3f51d71c38de 4d05dc3e571388c5314ccc07e747a6097dab13c1 02ee7668c7d6ca1e4387a10779f88dda64b13d1f 1e116a46a71a21c02869159992aeaf927ac42492 3113377e4bfb732630cbfcf425a41daf82ffedb1 e27c0ae0d5128e835caa212da367ea9f427cce19 f8b3c814a19c9dbd1284262270a6012d0f64333d 907c48e3ca7606f0357982b5960fc3abcedd2316 c6f8d43c60b48924870fe07f495af5669f63789c 0954aa206e197559dc7982212ed2ce1319949cd2 188701672b4babf83cbae557a211e2fb209dba2e 14b4884f7adb0b89bac98c34bc9e1606ebdc60f1 12e0d3a21cd44ec08f5561e86c7defff4ce4e83e 15655c9b0d97245be3a8dbcc3863ea584830f783 5f6315fba0e92733fb9da6e0f185a628d267a013 a005a75d69c663a75bd3b209d2fa5de40624b34c 318747e3c22fa4af72a9dba4804db36b71814022 e2acb5061abf30cd6f0358f07bb0d6da632af4ae
```
