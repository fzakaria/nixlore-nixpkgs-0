From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {electron-source.electron_38,electron_38-bin,electron-chromedriver_38}: init at 38.0.0
Date: Thu, 04 Sep 2025 09:19:10 +0000
Message-ID: <439990.c3252710351@nixpkgs.nixlore.dev>
In-Reply-To: <439990@nixpkgs.nixlore.dev>
References: <439990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439990#issuecomment-3252710351
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build is currently failing:
```
        > Step 3: Applying local patches...
        > patching file index.d.ts
        > patching file node_modules/lit-html/lit-html.js
        > patching file node_modules/@types/chai/index.d.ts
        > patching file node_modules/@types/trusted-types/index.d.ts
        > patching file node_modules/typescript/lib/lib.dom.d.ts
        > Hunk #1 succeeded at 8259 (offset 547 lines).
        > Hunk #2 succeeded at 13063 (offset 968 lines).
        > Hunk #3 succeeded at 22511 (offset 1479 lines).
        > patching file node_modules/ts-poet/build/Code.js
        > ERROR at //BUILD.gn:846:7: Undefined identifier
        >   if (checkout_clusterfuzz_data) {
        >       ^------------------------
        For full logs, run 'nix log /nix/store/8ff91wzdha59yrcjmpv0jmmzc5b5g3n1-electron-unwrapped-38.0.0.drv'.
```
