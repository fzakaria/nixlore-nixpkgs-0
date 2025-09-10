From: "three" <three@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] karakeep: 0.26.0 -> 0.27.0
Date: Wed, 10 Sep 2025 01:27:29 +0000
Message-ID: <441601.c3272877335@nixpkgs.nixlore.dev>
In-Reply-To: <441601@nixpkgs.nixlore.dev>
References: <441601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441601#issuecomment-3272877335
X-GitHub-Login: three
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting this error on my home lab, still need to investigate further.
```
karakeep-init-start[1153]: /nix/store/kfk4hxg51hqqq53w32v6ykzy278b88wi-karakeep-0.27.0/lib/karakeep/packages/db/migrate.ts:6
karakeep-init-start[1153]: migrate(db, { migrationsFolder: path.join(__dirname, "./drizzle") });
karakeep-init-start[1153]:                                           ^
karakeep-init-start[1153]: ReferenceError: __dirname is not defined in ES module scope
karakeep-init-start[1153]:     at <anonymous> (/nix/store/kfk4hxg51hqqq53w32v6ykzy278b88wi-karakeep-0.27.0/lib/karakeep/packages/db/migrate.ts:6:43)
karakeep-init-start[1153]:     at ModuleJob.run (node:internal/modules/esm/module_job:343:25)
karakeep-init-start[1153]:     at async onImport.tracePromise.__proto__ (node:internal/modules/esm/loader:647:26)
karakeep-init-start[1153]:     at async asyncRunEntryPointWithESMLoader (node:internal/modules/run_main:117:5)
```
