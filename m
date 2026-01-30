From: "zh4ngx" <zh4ngx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beeper: fix broken sed for auto_update_disabled
Date: Fri, 30 Jan 2026 19:16:14 +0000
Message-ID: <484180.c3825287760@nixpkgs.nixlore.dev>
In-Reply-To: <484180@nixpkgs.nixlore.dev>
References: <484180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484180#issuecomment-3825287760
X-GitHub-Login: zh4ngx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Consuming beeper from nixpkgs-unstable ([bfc1b8a](https://github.com/NixOS/nixpkgs/commit/bfc1b8a4574108ceef22f02bafcf6611380c100d)) I was receive the following error and beeper would fail to start:
> 
> ```
> $ beeper
> [RollingLogger] browser /home/rherna/.config/BeeperTexts/logs/browser
> This error originated either by throwing inside of an async function without a catch block, or by rejecting a promise which was not handled with .catch(). The promise rejected with the reason:
> SyntaxError: Unexpected token ','
>     at compileSourceTextModule (node:internal/modules/esm/utils:347:16)
>     at ModuleLoader.moduleStrategy (node:internal/modules/esm/translators:107:18)
>     at #translate (node:internal/modules/esm/loader:546:20)
>     at afterLoad (node:internal/modules/esm/loader:596:29)
>     at ModuleLoader.loadAndTranslate (node:internal/modules/esm/loader:601:12)
>     at #createModuleJob (node:internal/modules/esm/loader:624:36)
>     at #getJobFromResolveResult (node:internal/modules/esm/loader:343:34)
>     at ModuleLoader.getModuleJobForImport (node:internal/modules/esm/loader:311:41)
>     at async onImport.tracePromise.__proto__ (node:internal/modules/esm/loader:664:25)
> ```
> 
> With this change `beeper` starts as normal, thanks @zh4ngx

:pray: thanks for the quick review!
