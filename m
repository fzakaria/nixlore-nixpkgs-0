From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] electron-{source,bin,chromedriver}: updates
Date: Tue, 11 Nov 2025 21:12:22 +0000
Message-ID: <459455.c3518742383@nixpkgs.nixlore.dev>
In-Reply-To: <459455@nixpkgs.nixlore.dev>
References: <459455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459455#issuecomment-3518742383
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`electron-source.electron_39` does not build. See <https://hydra.nixos.org/build/312855612>. The `nixpkgs-review` in https://github.com/NixOS/nixpkgs/pull/459455#issuecomment-3503782477 pointed out the same and the force-push that followed only touched electron 37.

~~~
Updating Autotools / GNU config script to a newer upstream version: ./third_party/breakpad/breakpad/autotools/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./third_party/electron_node/deps/cares/config/config.guess
Updating Autotools / GNU config script to a newer upstream version: ./third_party/nasm/autoconf/helpers/config.guess
Updating Autotools / GNU config script to a newer upstream version: ./third_party/icu/source/config.guess
Updating Autotools / GNU config script to a newer upstream version: ./third_party/farmhash/src/config.guess
Updating Autotools / GNU config script to a newer upstream version: ./third_party/dawn/third_party/dxc/autoconf/config.guess
Updating Autotools / GNU config script to a newer upstream version: ./third_party/breakpad/breakpad/autotools/config.guess
Running phase: configurePhase
Step 3: Applying local patches...
patching file index.d.ts
patching file node_modules/lit-html/lit-html.js
patching file node_modules/@types/chai/index.d.ts
patching file node_modules/@types/trusted-types/index.d.ts
patching file node_modules/typescript/lib/lib.dom.d.ts
Hunk #1 succeeded at 8259 (offset 547 lines).
Hunk #2 succeeded at 13063 (offset 968 lines).
Hunk #3 succeeded at 22511 (offset 1479 lines).
patching file node_modules/ts-poet/build/Code.js
ERROR at //BUILD.gn:1158:9: Unable to load "/build/src/third_party/blink/web_tests/BUILD.gn".
        "//third_party/blink/web_tests:wpt_tests",
        ^----------------------------------------
~~~
