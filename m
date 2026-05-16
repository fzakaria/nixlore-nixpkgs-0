From: "mrdev023" <mrdev023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] husky: 8.0.3 -> 9.1.7
Date: Sat, 16 May 2026 13:37:49 +0000
Message-ID: <494397.c4467014012@nixpkgs.nixlore.dev>
In-Reply-To: <494397@nixpkgs.nixlore.dev>
References: <494397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494397#issuecomment-4467014012
X-GitHub-Login: mrdev023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iamanaws It's strange, now i got 

```
./result/bin/husky                                                                                                                              ─╯
node:fs:3104
  binding.copyFile(
          ^

Error: ENOENT: no such file or directory, copyfile '/nix/store/yqrxdim22wspzwi6y3i34xaza676ndhx-husky-9.1.7/lib/node_modules/husky/husky' -> '.husky/_/h'
    at Object.copyFileSync (node:fs:3104:11)
    at default (file:///nix/store/yqrxdim22wspzwi6y3i34xaza676ndhx-husky-9.1.7/lib/node_modules/husky/index.js:21:4)
    at file:///nix/store/yqrxdim22wspzwi6y3i34xaza676ndhx-husky-9.1.7/lib/node_modules/husky/bin.js:26:16
    at ModuleJob.run (node:internal/modules/esm/module_job:430:25)
    at async onImport.tracePromise.__proto__ (node:internal/modules/esm/loader:661:26)
    at async asyncRunEntryPointWithESMLoader (node:internal/modules/run_main:101:5) {
  errno: -2,
  code: 'ENOENT',
  syscall: 'copyfile',
  path: '/nix/store/yqrxdim22wspzwi6y3i34xaza676ndhx-husky-9.1.7/lib/node_modules/husky/husky',
  dest: '.husky/_/h'
}

Node.js v24.14.1
```
