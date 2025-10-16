From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feishin: 0.12.6 -> 0.20.0
Date: Thu, 16 Oct 2025 13:27:33 +0000
Message-ID: <428283.c3410894528@nixpkgs.nixlore.dev>
In-Reply-To: <428283@nixpkgs.nixlore.dev>
References: <428283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428283#issuecomment-3410894528
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 428283`
Commit: [`5a6811ccfe7bb5a9f3083be5aea48af94fc38051`](https://github.com/NixOS/nixpkgs/commit/5a6811ccfe7bb5a9f3083be5aea48af94fc38051) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5a6811ccfe7bb5a9f3083be5aea48af94fc38051..pull/428283/head))
Merge: [`647b8fd08054c549e05ec5cddf51660d08e3f207`](https://github.com/NixOS/nixpkgs/commit/647b8fd08054c549e05ec5cddf51660d08e3f207)

Logs: https://github.com/matteo-pacini/nixpkgs-review-gha/actions/runs/18562058610

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- feishin

---
### `aarch64-linux`

  :x: 1 package failed to build:

- feishin

---

Error logs: `aarch64-linux`

feishin
<pre>../../out/remote/remote.js                            1,443.76 kB │ gzip: 418.31 kB │ map: 16,013.32 kB

(!) Some chunks are larger than 500 kB after minification. Consider:
- Using dynamic import() to code-split the application
- Use build.rollupOptions.output.manualChunks to improve chunking: https://rollupjs.org/configuration-options/#output-manualchunks
- Adjust chunk size limit for this warning via build.chunkSizeWarningLimit.
✓ built in 5.67s
  • electron-builder  version=26.0.12 os=6.11.0-1018-azure
  • loaded configuration  file=/build/source/electron-builder.yml
  • writing effective config  file=dist/builder-effective-config.yaml
  • skipped dependencies rebuild  reason=npmRebuild is set to false
  • packaging       platform=linux arch=arm64 electron=37.6.1 appOutDir=dist/linux-arm64-unpacked
  • custom electronDist provided but no zip found; assuming unpacked electron directory.  electronDist=/nix/store/vss8w79937pgm8sci6ryc1qz53sqiwlz-electron-unwrapped-37.6.1/libexec/electron expectedFile=electron-v37.6.1-linux-arm64.zip
  • copying Electron  source=/nix/store/vss8w79937pgm8sci6ryc1qz53sqiwlz-electron-unwrapped-37.6.1/libexec/electron destination=/build/source/dist/linux-arm64-unpacked
buildPhase completed in 1 minutes 3 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
cp: cannot stat &#x27;dist/linux-unpacked/locales&#x27;: No such file or directory
cp: cannot stat &#x27;dist/linux-unpacked/resources&#x27;: No such file or directory
cp: cannot stat &#x27;dist/linux-unpacked/resources.pak&#x27;: No such file or directory</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- feishin

---

Error logs: `x86_64-darwin`

feishin
<pre>../../out/remote/Inter-VariableFont_slnt_wght.ttf       803.38 kB
../../out/remote/NotoSansJP-VariableFont_wght.ttf     9,127.35 kB
../../out/remote/remote.css                             214.88 kB │ gzip:  32.30 kB
../../out/remote/manifest.js                              0.04 kB │ gzip:   0.06 kB │ map:      0.09 kB
../../out/remote/worker.js                                0.56 kB │ gzip:   0.34 kB │ map:      2.05 kB
../../out/remote/remote.js                            1,443.76 kB │ gzip: 418.31 kB │ map: 16,013.32 kB

(!) Some chunks are larger than 500 kB after minification. Consider:
- Using dynamic import() to code-split the application
- Use build.rollupOptions.output.manualChunks to improve chunking: https://rollupjs.org/configuration-options/#output-manualchunks
- Adjust chunk size limit for this warning via build.chunkSizeWarningLimit.
✓ built in 11.97s
  • electron-builder  version=26.0.12 os=24.6.0
  • loaded configuration  file=/nix/build/nix-10927-1685707521/source/electron-builder.yml
  • writing effective config  file=dist/builder-effective-config.yaml
  • skipped dependencies rebuild  reason=npmRebuild is set to false
  • packaging       platform=linux arch=x64 electron=37.6.1 appOutDir=dist/linux-unpacked
  • custom electronDist provided but no zip found; assuming unpacked electron directory.  electronDist= expectedFile=electron-v37.6.1-linux-x64.zip
  • copying Electron  source=/nix/build/nix-10927-1685707521/source destination=/nix/build/nix-10927-1685707521/source/dist/linux-unpacked
  ⨯ ENAMETOOLONG: name too long, copyfile &#x27;/nix/build/nix-10927-1685707521/source/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/node_modules/.pnpm/@mantine+core@8.2.8_@mantine+hooks@8.2.8_react@19.1.0__@types+react@18.3.23_react-dom@19.1.0_react@19.1.0__react@19.1.0/node_modules/@mantine/core/lib/core/styles-api/use-styles/get-class-name/get-resolved-class-names/get-resolved-class-names.d.ts&#x27; -&gt; &#x27;/nix/build/nix-10927-1685707521/source/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/node_modules/.pnpm/@mantine+core@8.2.8_@mantine+hooks@8.2.8_react@19.1.0__@types+react@18.3.23_react-dom@19.1.0_react@19.1.0__react@19.1.0/node_modules/@mantine/core/lib/core/styles-api/use-styles/get-class-name/get-resolved-class-names/get-resolved-class-names.d.ts&#x27;  failedTask=build stackTrace=Error: ENAMETOOLONG: name too long, copyfile &#x27;/nix/build/nix-10927-1685707521/source/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/node_modules/.pnpm/@mantine+core@8.2.8_@mantine+hooks@8.2.8_react@19.1.0__@types+react@18.3.23_react-dom@19.1.0_react@19.1.0__react@19.1.0/node_modules/@mantine/core/lib/core/styles-api/use-styles/get-class-name/get-resolved-class-names/get-resolved-class-names.d.ts&#x27; -&gt; &#x27;/nix/build/nix-10927-1685707521/source/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/dist/linux-unpacked/node_modules/.pnpm/@mantine+core@8.2.8_@mantine+hooks@8.2.8_react@19.1.0__@types+react@18.3.23_react-dom@19.1.0_react@19.1.0__react@19.1.0/node_modules/@mantine/core/lib/core/styles-api/use-styles/get-class-name/get-resolved-class-names/get-resolved-class-names.d.ts&#x27;</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- feishin

---

Error logs: `aarch64-darwin`

feishin
<pre>../../out/remote/Inter-VariableFont_slnt_wght.ttf       803.38 kB
../../out/remote/NotoSansJP-VariableFont_wght.ttf     9,127.35 kB
../../out/remote/remote.css                             214.88 kB │ gzip:  32.30 kB
../../out/remote/manifest.js                              0.04 kB │ gzip:   0.06 kB │ map:      0.09 kB
../../out/remote/worker.js                                0.56 kB │ gzip:   0.34 kB │ map:      2.05 kB
../../out/remote/remote.js                            1,443.76 kB │ gzip: 418.31 kB │ map: 16,013.32 kB

(!) Some chunks are larger than 500 kB after minification. Consider:
- Using dynamic import() to code-split the application
- Use build.rollupOptions.output.manualChunks to improve chunking: https://rollupjs.org/configuration-options/#output-manualchunks
- Adjust chunk size limit for this warning via build.chunkSizeWarningLimit.
✓ built in 10.23s
  • electron-builder  version=26.0.12 os=24.6.0
  • loaded configuration  file=/nix/build/nix-5422-4095753003/source/electron-builder.yml
  • writing effective config  file=dist/builder-effective-config.yaml
  • skipped dependencies rebuild  reason=npmRebuild is set to false
  • packaging       platform=linux arch=arm64 electron=37.6.1 appOutDir=dist/linux-arm64-unpacked
  • custom electronDist provided but no zip found; assuming unpacked electron directory.  electronDist= expectedFile=electron-v37.6.1-linux-arm64.zip
  • copying Electron  source=/nix/build/nix-5422-4095753003/source destination=/nix/build/nix-5422-4095753003/source/dist/linux-arm64-unpacked
  ⨯ ENAMETOOLONG: name too long, copyfile &#x27;/nix/build/nix-5422-4095753003/source/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/node_modules/.pnpm/@typescript-eslint+eslint-plugin@8.32.1_@typescript-eslint+parser@8.32.1_eslint@9.27.0__ebbffd96e1ee1aa5176d902f406061fb/node_modules/@typescript-eslint/eslint-plugin/dist/rules/prefer-optional-chain-utils/PreferOptionalChainOptions.d.ts.map&#x27; -&gt; &#x27;/nix/build/nix-5422-4095753003/source/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/node_modules/.pnpm/@typescript-eslint+eslint-plugin@8.32.1_@typescript-eslint+parser@8.32.1_eslint@9.27.0__ebbffd96e1ee1aa5176d902f406061fb/node_modules/@typescript-eslint/eslint-plugin/dist/rules/prefer-optional-chain-utils/PreferOptionalChainOptions.d.ts.map&#x27;  failedTask=build stackTrace=Error: ENAMETOOLONG: name too long, copyfile &#x27;/nix/build/nix-5422-4095753003/source/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/node_modules/.pnpm/@typescript-eslint+eslint-plugin@8.32.1_@typescript-eslint+parser@8.32.1_eslint@9.27.0__ebbffd96e1ee1aa5176d902f406061fb/node_modules/@typescript-eslint/eslint-plugin/dist/rules/prefer-optional-chain-utils/PreferOptionalChainOptions.d.ts.map&#x27; -&gt; &#x27;/nix/build/nix-5422-4095753003/source/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/dist/linux-arm64-unpacked/node_modules/.pnpm/@typescript-eslint+eslint-plugin@8.32.1_@typescript-eslint+parser@8.32.1_eslint@9.27.0__ebbffd96e1ee1aa5176d902f406061fb/node_modules/@typescript-eslint/eslint-plugin/dist/rules/prefer-optional-chain-utils/PreferOptionalChainOptions.d.ts.map&#x27;</pre>
