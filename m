From: "speelbarrow" <speelbarrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vesktop
Date: Wed, 28 Jan 2026 04:29:53 +0000
Message-ID: <484618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484618
X-GitHub-Login: speelbarrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

Try to build Vesktop 1.6.4 on macOS

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/320450241

### Relevant log output
```console
building '/nix/store/05sqb1vz1p57ahis7nslxad0gcq5z5i9-vesktop-1.6.4.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/9j58hd46ahlvs5h2qdbn6vpa1sj0hgr9-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Executing pnpmConfigHook
 ERROR  ENOENT: no such file or directory, mkdir '/homeless-shelter/Library/pnpm/.tools/pnpm/10.7.1_tmp_2081'
For help, run: pnpm help
Found 'pnpm' with version ''
Using fetcherVersion: 2
Configuring pnpm store
/nix/var/nix/builds/nix-1678-1325245197 /nix/var/nix/builds/nix-1678-1325245197/source
/nix/var/nix/builds/nix-1678-1325245197/source
Installing dependencies
Lockfile is up to date, resolution step is skipped
Packages: +746

Progress: resolved 0, reused 1, downloaded 0, added 0
Progress: resolved 0, reused 112, downloaded 0, added 0
Progress: resolved 0, reused 275, downloaded 0, added 0
Progress: resolved 0, reused 381, downloaded 0, added 0
Progress: resolved 0, reused 693, downloaded 0, added 19
Progress: resolved 0, reused 694, downloaded 0, added 45
Progress: resolved 0, reused 694, downloaded 0, added 107
Progress: resolved 0, reused 694, downloaded 0, added 148
Progress: resolved 0, reused 694, downloaded 0, added 223
Progress: resolved 0, reused 694, downloaded 0, added 301
Progress: resolved 0, reused 694, downloaded 0, added 372
Progress: resolved 0, reused 694, downloaded 0, added 416
Progress: resolved 0, reused 694, downloaded 0, added 463
Progress: resolved 0, reused 694, downloaded 0, added 601
Progress: resolved 0, reused 694, downloaded 0, added 639
Progress: resolved 0, reused 694, downloaded 0, added 657
Progress: resolved 0, reused 694, downloaded 0, added 665
Progress: resolved 0, reused 694, downloaded 0, added 690
Progress: resolved 0, reused 694, downloaded 0, added 717
Progress: resolved 0, reused 694, downloaded 0, added 745
Progress: resolved 0, reused 694, downloaded 0, added 746, done

devDependencies:
+ libvesktop <- packages/libvesktop

Done in 4.3s using pnpm v10.28.0
Patching scripts
patching script interpreter paths in node_modules/@develar node_modules/@electron node_modules/@esbuild node_modules/@eslint node_modules/@eslint-community node_modules/@fal-works node_modules/@gar node_modules/@humanfs node_modules/@humanwhocodes node_modules/@isaacs node_modules/@malept node_modules/@npmcli node_modules/@pkgjs node_modules/@pkgr node_modules/@rtsao node_modules/@sindresorhus node_modules/@stylistic node_modules/@szmarczak node_modules/@tootallnate node_modules/@types node_modules/@typescript-eslint node_modules/@vencord node_modules/@xmldom node_modules/7zip-bin node_modules/abbrev node_modules/acorn node_modules/acorn-jsx node_modules/agent-base node_modules/agentkeepalive node_modules/aggregate-error node_modules/ajv node_modules/ajv-keywords node_modules/ansi-regex node_modules/ansi-styles node_modules/app-builder-bin node_modules/app-builder-lib node_modules/aproba node_modules/archiver node_modules/archiver-utils node_modules/are-we-there-yet node_modules/argparse node_modules/arr-diff node_modules/arr-union node_modules/array-buffer-byte-length node_modules/array-includes node_modules/array-unique node_modules/array.prototype.findlast node_modules/array.prototype.findlastindex node_modules/array.prototype.flat node_modules/array.prototype.flatmap node_modules/array.prototype.tosorted node_modules/arraybuffer.prototype.slice node_modules/arrpc node_modules/assert-plus node_modules/assign-symbols node_modules/astral-regex node_modules/async node_modules/async-exit-hook node_modules/async-function node_modules/asynckit node_modules/at-least-node node_modules/atob node_modules/available-typed-arrays node_modules/balanced-match node_modules/base node_modules/base64-js node_modules/bl node_modules/bluebird node_modules/bluebird-lst node_modules/boolean node_modules/brace-expansion node_modules/buffer node_modules/buffer-crc32 node_modules/buffer-from node_modules/builder-util node_modules/builder-util-runtime node_modules/cacache node_modules/cache-base node_modules/cacheable-lookup node_modules/cacheable-request node_modules/call-bind node_modules/call-bind-apply-helpers node_modules/call-bound node_modules/callsites node_modules/chalk node_modules/chownr node_modules/chromium-pickle-js node_modules/ci-info node_modules/class-utils node_modules/clean-stack node_modules/cli-cursor node_modules/cli-spinners node_modules/cli-truncate node_modules/cliui node_modules/clone node_modules/clone-response node_modules/collection-visit node_modules/color-convert node_modules/color-name node_modules/color-support node_modules/combined-stream node_modules/commander node_modules/compare-version node_modules/component-emitter node_modules/compress-commons node_modules/concat-map node_modules/config-file-ts node_modules/console-control-strings node_modules/copy-descriptor node_modules/core-util-is node_modules/crc node_modules/crc-32 node_modules/crc32-stream node_modules/cross-spawn node_modules/csstype node_modules/data-view-buffer node_modules/data-view-byte-length node_modules/data-view-byte-offset node_modules/debug node_modules/decode-uri-component node_modules/decompress-response node_modules/deep-is node_modules/defaults node_modules/defer-to-connect node_modules/define-data-property node_modules/define-properties node_modules/define-property node_modules/delayed-stream node_modules/delegates node_modules/detect-libc node_modules/detect-node node_modules/dir-compare node_modules/dmg-builder node_modules/dmg-license node_modules/doctrine node_modules/dotenv node_modules/dotenv-expand node_modules/dunder-proto node_modules/eastasianwidth node_modules/ejs node_modules/electron node_modules/electron-builder node_modules/electron-builder-squirrel-windows node_modules/electron-publish node_modules/electron-updater node_modules/emoji-regex node_modules/encoding node_modules/end-of-stream node_modules/env-paths node_modules/err-code node_modules/es-abstract node_modules/es-define-property node_modules/es-errors node_modules/es-iterator-helpers node_modules/es-object-atoms node_modules/es-set-tostringtag node_modules/es-shim-unscopables node_modules/es-to-primitive node_modules/es6-error node_modules/esbuild node_modules/escalade node_modules/escape-string-regexp node_modules/eslint node_modules/eslint-import-resolver-alias node_modules/eslint-import-resolver-node node_modules/eslint-module-utils node_modules/eslint-plugin-import node_modules/eslint-plugin-path-alias node_modules/eslint-plugin-prettier node_modules/eslint-plugin-react node_modules/eslint-plugin-simple-header node_modules/eslint-plugin-simple-import-sort node_modules/eslint-plugin-unused-imports node_modules/eslint-scope node_modules/eslint-visitor-keys node_modules/espree node_modules/esquery node_modules/esrecurse node_modules/estraverse node_modules/esutils node_modules/expand-tilde node_modules/exponential-backoff node_modules/extend-shallow node_modules/extract-zip node_modules/extsprintf node_modules/fast-deep-equal node_modules/fast-diff node_modules/fast-json-stable-stringify node_modules/fast-levenshtein node_modules/fd-slicer node_modules/fdir node_modules/file-entry-cache node_modules/filelist node_modules/find-file-up node_modules/find-pkg node_modules/find-up node_modules/flat-cache node_modules/flatted node_modules/for-each node_modules/for-in node_modules/foreground-child node_modules/form-data node_modules/fragment-cache node_modules/fs-constants node_modules/fs-extra node_modules/fs-minipass node_modules/fs.realpath node_modules/fsevents node_modules/function-bind node_modules/function.prototype.name node_modules/functions-have-names node_modules/gauge node_modules/generator-function node_modules/get-caller-file node_modules/get-intrinsic node_modules/get-proto node_modules/get-stream node_modules/get-symbol-description node_modules/get-tsconfig node_modules/get-value node_modules/glob node_modules/glob-parent node_modules/global-agent node_modules/global-modules node_modules/global-prefix node_modules/globals node_modules/globalthis node_modules/gopd node_modules/got node_modules/graceful-fs node_modules/has-bigints node_modules/has-flag node_modules/has-property-descriptors node_modules/has-proto node_modules/has-symbols node_modules/has-tostringtag node_modules/has-unicode node_modules/has-value node_modules/has-values node_modules/hasown node_modules/highlight.js node_modules/homedir-polyfill node_modules/hosted-git-info node_modules/http-cache-semantics node_modules/http-proxy-agent node_modules/http2-wrapper node_modules/https-proxy-agent node_modules/humanize-ms node_modules/iconv-corefoundation node_modules/iconv-lite node_modules/ieee754 node_modules/ignore node_modules/import-fresh node_modules/imurmurhash node_modules/indent-string node_modules/infer-owner node_modules/inflight node_modules/inherits node_modules/ini node_modules/internal-slot node_modules/ip-address node_modules/is-accessor-descriptor node_modules/is-array-buffer node_modules/is-async-function node_modules/is-bigint node_modules/is-boolean-object node_modules/is-buffer node_modules/is-callable node_modules/is-ci node_modules/is-core-module node_modules/is-data-descriptor node_modules/is-data-view node_modules/is-date-object node_modules/is-descriptor node_modules/is-extendable node_modules/is-extglob node_modules/is-finalizationregistry node_modules/is-fullwidth-code-point node_modules/is-generator-function node_modules/is-glob node_modules/is-interactive node_modules/is-lambda node_modules/is-map node_modules/is-negative-zero node_modules/is-number node_modules/is-number-object node_modules/is-plain-object node_modules/is-regex node_modules/is-set node_modules/is-shared-array-buffer node_modules/is-string node_modules/is-symbol node_modules/is-typed-array node_modules/is-unicode-supported node_modules/is-weakmap node_modules/is-weakref node_modules/is-weakset node_modules/is-windows node_modules/isarray node_modules/isbinaryfile node_modules/isexe node_modules/isobject node_modules/iterator.prototype node_modules/jackspeak node_modules/jake node_modules/jiti node_modules/js-tokens node_modules/js-yaml node_modules/json-buffer node_modules/json-schema-traverse node_modules/json-stable-stringify-without-jsonify node_modules/json-stringify-safe node_modules/json5 node_modules/jsonfile node_modules/jsx-ast-utils node_modules/keyv node_modules/kind-of node_modules/lazy-val node_modules/lazystream node_modules/levn node_modules/libvesktop node_modules/locate-path node_modules/lodash node_modules/lodash.defaults node_modules/lodash.difference node_modules/lodash.escaperegexp node_modules/lodash.flatten node_modules/lodash.isequal node_modules/lodash.isplainobject node_modules/lodash.merge node_modules/lodash.union node_modules/log-symbols node_modules/loose-envify node_modules/lowercase-keys node_modules/lru-cache node_modules/make-fetch-happen node_modules/map-cache node_modules/map-visit node_modules/matcher node_modules/math-intrinsics node_modules/mime node_modules/mime-db node_modules/mime-types node_modules/mimic-fn node_modules/mimic-response node_modules/minimatch node_modules/minimist node_modules/minipass node_modules/minipass-collect node_modules/minipass-fetch node_modules/minipass-flush node_modules/minipass-pipeline node_modules/minipass-sized node_modules/minizlib node_modules/mixin-deep node_modules/mkdirp node_modules/moment node_modules/ms node_modules/nanomatch node_modules/natural-compare node_modules/negotiator node_modules/node-abi node_modules/node-addon-api node_modules/node-api-version node_modules/node-gyp node_modules/nopt node_modules/normalize-path node_modules/normalize-url node_modules/npmlog node_modules/object-assign node_modules/object-copy node_modules/object-inspect node_modules/object-keys node_modules/object-visit node_modules/object.assign node_modules/object.entries node_modules/object.fromentries node_modules/object.groupby node_modules/object.pick node_modules/object.values node_modules/once node_modules/onetime node_modules/optionator node_modules/ora node_modules/own-keys node_modules/p-cancelable node_modules/p-limit node_modules/p-locate node_modules/p-map node_modules/package-json-from-dist node_modules/parent-module node_modules/parse-passwd node_modules/pascalcase node_modules/path-exists node_modules/path-is-absolute node_modules/path-key node_modules/path-parse node_modules/path-scurry node_modules/pe-library node_modules/pend node_modules/picocolors node_modules/picomatch node_modules/plist node_modules/possible-typed-array-names node_modules/prelude-ls node_modules/prettier node_modules/prettier-linter-helpers node_modules/proc-log node_modules/process-nextick-args node_modules/progress node_modules/promise-inflight node_modules/promise-retry node_modules/prop-types node_modules/pump node_modules/punycode node_modules/quick-lru node_modules/react-is node_modules/read-binary-file-arch node_modules/readable-stream node_modules/readdir-glob node_modules/reflect.getprototypeof node_modules/regex-not node_modules/regexp.prototype.flags node_modules/require-directory node_modules/resedit node_modules/resolve node_modules/resolve-alpn node_modules/resolve-dir node_modules/resolve-from node_modules/resolve-pkg-maps node_modules/resolve-url node_modules/responselike node_modules/restore-cursor node_modules/ret node_modules/retry node_modules/rimraf node_modules/roarr node_modules/safe-array-concat node_modules/safe-buffer node_modules/safe-push-apply node_modules/safe-regex node_modules/safe-regex-test node_modules/safer-buffer node_modules/sanitize-filename node_modules/sax node_modules/semver node_modules/semver-compare node_modules/serialize-error node_modules/set-blocking node_modules/set-function-length node_modules/set-function-name node_modules/set-proto node_modules/set-value node_modules/shebang-command node_modules/shebang-regex node_modules/side-channel node_modules/side-channel-list node_modules/side-channel-map node_modules/side-channel-weakmap node_modules/signal-exit node_modules/simple-update-notifier node_modules/slice-ansi node_modules/smart-buffer node_modules/snapdragon node_modules/socks node_modules/socks-proxy-agent node_modules/source-map node_modules/source-map-resolve node_modules/source-map-support node_modules/source-map-url node_modules/split-string node_modules/sprintf-js node_modules/ssri node_modules/stat-mode node_modules/static-extend node_modules/stop-iteration-iterator node_modules/string_decoder node_modules/string-width node_modules/string-width-cjs node_modules/string.prototype.matchall node_modules/string.prototype.repeat node_modules/string.prototype.trim node_modules/string.prototype.trimend node_modules/string.prototype.trimstart node_modules/strip-ansi node_modules/strip-ansi-cjs node_modules/strip-bom node_modules/strip-json-comments node_modules/sumchecker node_modules/supports-color node_modules/supports-preserve-symlinks-flag node_modules/synckit node_modules/tagged-tag node_modules/tar node_modules/tar-stream node_modules/temp-file node_modules/tiny-async-pool node_modules/tiny-typed-emitter node_modules/tinyglobby node_modules/tmp node_modules/tmp-promise node_modules/to-object-path node_modules/to-regex node_modules/truncate-utf8-bytes node_modules/ts-api-utils node_modules/ts-pattern node_modules/tsconfig-paths node_modules/tsx node_modules/type-check node_modules/type-fest node_modules/typed-array-buffer node_modules/typed-array-byte-length node_modules/typed-array-byte-offset node_modules/typed-array-length node_modules/typescript node_modules/typescript-eslint node_modules/unbox-primitive node_modules/undici-types node_modules/union-value node_modules/unique-filename node_modules/unique-slug node_modules/universalify node_modules/unset-value node_modules/uri-js node_modules/urix node_modules/use node_modules/utf8-byte-length node_modules/util-deprecate node_modules/verror node_modules/wcwidth node_modules/which node_modules/which-boxed-primitive node_modules/which-builtin-type node_modules/which-collection node_modules/which-typed-array node_modules/wide-align node_modules/word-wrap node_modules/wrap-ansi node_modules/wrap-ansi-cjs node_modules/wrappy node_modules/ws node_modules/xml-formatter node_modules/xml-parser-xo node_modules/xmlbuilder node_modules/y18n node_modules/yallist node_modules/yargs node_modules/yargs-parser node_modules/yauzl node_modules/yocto-queue node_modules/zip-stream node_modules/.bin node_modules/.modules.yaml node_modules/.pnpm node_modules/.pnpm-workspace-state-v1.json
node_modules/@electron/get/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/gcd67mjxz5b67qrd0isxr6hvay2k50w4-nodejs-22.21.1/bin/node"
node_modules/@electron/asar/bin/asar.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/gcd67mjxz5b67qrd0isxr6hvay2k50w4-nodejs-22.21.1/bin/node"
node_modules/@electron/osx-sign/bin/electron-osx-flat.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/gcd67mjxz5b67qrd0isxr6hvay2k50w4-nodejs-22.21.1/bin/node"
node_modules/@electron/osx-sign/bin/electron-osx-sign.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/gcd67mjxz5b67qrd0isxr6hvay2k50w4-nodejs-22.21.1/bin/node"
node_modules/@electron/rebuild/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/gcd67mjxz5b67qrd0isxr6hvay2k50w4-nodejs-22.21.1/bin/node"
node_modules/@electron/fuses/dist/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/gcd67mjxz5b67qrd0isxr6hvay2k50w4-nodejs-22.21.1/bin/node"
node_modules/acorn/bin/acorn: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/gcd67mjxz5b67qrd0isxr6hvay2k50w4-nodejs-22.21.1/bin/node"
node_modules/app-builder-lib/node_modules/which/bin/which.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/gcd67mjxz5b67qrd0isxr6hvay2k50w4-nodejs-22.21.1/bin/node"
node_modules/arrpc/src/index.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/gcd67mjxz5b67qrd0isxr6hvay2k50w4-nodejs-22.21.1/bin/node"
node_modules/atob/bin/atob.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/gcd67mjxz5b67qrd0isxr6hvay2k50w4-nodejs-22.21.1/bin/node"
node_modules/cacache/node_modules/glob/dist/esm/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/gcd67mjxz5b67qrd0isxr6hvay2k50w4-nodejs-22.21.1/bin/node"
node_modules/color-support/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/gcd67mjxz5b67qrd0isxr6hvay2k50w4-nodejs-22.21.1/bin/node"
node_modules/config-file-ts/node_modules/glob/dist/esm/bin.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/gcd67mjxz5b67qrd0isxr6hvay2k50w4-nodejs-22.21.1/bin/node"
node_modules/crc-32/bin/crc32.njs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/gcd67mjxz5b67qrd0isxr6hvay2k50w4-nodejs-22.21.1/bin/node"
node_modules/dmg-license/bin/dmg-license.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/gcd67mjxz5b67qrd0isxr6hvay2k50w4-nodejs-22.21.1/bin/node"
node_modules/ejs/bin/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/gcd67mjxz5b67qrd0isxr6hvay2k50w4-nodejs-22.21.1/bin/node"
node_modules/electron/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/gcd67mjxz5b67qrd0isxr6hvay2k50w4-nodejs-22.21.1/bin/node"
node_modules/electron-builder/install-app-deps.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/gcd67mjxz5b67qrd0isxr6hvay2k50w4-nodejs-22.21.1/bin/node"
node_modules/electron-builder/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/gcd67mjxz5b67qrd0isxr6hvay2k50w4-nodejs-22.21.1/bin/node"
node_modules/electron-builder-squirrel-windows/node_modules/node-gyp/bin/node-gyp.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/gcd67mjxz5b67qrd0isxr6hvay2k50w4-nodejs-22.21.1/bin/node"
node_modules/electron-builder-squirrel-windows/node_modules/node-gyp/gyp/tools/emacs/run-unit-tests.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/ajqq0fg2winazdlc9w42qikqdf2hdrm9-bash-5.3p3/bin/sh"
node_modules/electron-builder-squirrel-windows/node_modules/node-gyp/gyp/gyp: interpreter directive changed from "#!/bin/sh" to "/nix/store/ajqq0fg2winazdlc9w42qikqdf2hdrm9-bash-5.3p3/bin/sh"
node_modules/electron-builder-squirrel-windows/node_modules/@electron/osx-sign/bin/electron-osx-flat.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/gcd67mjxz5b67qrd0isxr6hvay2k50w4-nodejs-22.21.1/bin/node"
node_modules/electron-builder-squirrel-windows/node_modules/@electron/osx-sign/bin/electron-osx-sign.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/gcd67mjxz5b67qrd0isxr6hvay2k50w4-nodejs-22.21.1/bin/node"
node_modules/electron-builder-squirrel-windows/node_modules/@electron/rebuild/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/gcd67mjxz5b67qrd0isxr6hvay2k50w4-nodejs-22.21.1/bin/node"
node_modules/electron-builder-squirrel-windows/node_modules/nopt/bin/nopt.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/gcd67mjxz5b67qrd0isxr6hvay2k50w4-nodejs-22.21.1/bin/node"
node_modules/electron-updater/node_modules/js-yaml/bin/js-yaml.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/gcd67mjxz5b67qrd0isxr6hvay2k50w4-nodejs-22.21.1/bin/node"
node_modules/electron-updater/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/gcd67mjxz5b67qrd0isxr6hvay2k50w4-nodejs-22.21.1/bin/node"
node_modules/esbuild/bin/esbuild: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/gcd67mjxz5b67qrd0isxr6hvay2k50w4-nodejs-22.21.1/bin/node"
node_modules/eslint/bin/eslint.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/gcd67mjxz5b67qrd0isxr6hvay2k50w4-nodejs-22.21.1/bin/node"
node_modules/eslint-plugin-import/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/gcd67mjxz5b67qrd0isxr6hvay2k50w4-nodejs-22.21.1/bin/node"
node_modules/eslint-plugin-react/node_modules/resolve/bin/resolve: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/gcd67mjxz5b67qrd0isxr6hvay2k50w4-nodejs-22.21.1/bin/node"
node_modules/eslint-plugin-react/node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/gcd67mjxz5b67qrd0isxr6hvay2k50w4-nodejs-22.21.1/bin/node"
node_modules/extract-zip/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/gcd67mjxz5b67qrd0isxr6hvay2k50w4-nodejs-22.21.1/bin/node"
node_modules/global-prefix/node_modules/which/bin/which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/gcd67mjxz5b67qrd0isxr6hvay2k50w4-nodejs-22.21.1/bin/node"
node_modules/is-ci/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/gcd67mjxz5b67qrd0isxr6hvay2k50w4-nodejs-22.21.1/bin/node"
node_modules/jake/bin/bash_completion.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/ajqq0fg2winazdlc9w42qikqdf2hdrm9-bash-5.3p3/bin/bash"
node_modules/jake/bin/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/gcd67mjxz5b67qrd0isxr6hvay2k50w4-nodejs-22.21.1/bin/node"
node_modules/jiti/lib/jiti-cli.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/gcd67mjxz5b67qrd0isxr6hvay2k50w4-nodejs-22.21.1/bin/node"
node_modules/js-yaml/bin/js-yaml.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/gcd67mjxz5b67qrd0isxr6hvay2k50w4-nodejs-22.21.1/bin/node"
node_modules/json5/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/gcd67mjxz5b67qrd0isxr6hvay2k50w4-nodejs-22.21.1/bin/node"
node_modules/loose-envify/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/gcd67mjxz5b67qrd0isxr6hvay2k50w4-nodejs-22.21.1/bin/node"
node_modules/mime/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/gcd67mjxz5b67qrd0isxr6hvay2k50w4-nodejs-22.21.1/bin/node"
node_modules/mkdirp/bin/cmd.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/gcd67mjxz5b67qrd0isxr6hvay2k50w4-nodejs-22.21.1/bin/node"
node_modules/node-addon-api/tools/conversion.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/gcd67mjxz5b67qrd0isxr6hvay2k50w4-nodejs-22.21.1/bin/node"
node_modules/node-gyp/bin/node-gyp.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/gcd67mjxz5b67qrd0isxr6hvay2k50w4-nodejs-22.21.1/bin/node"
node_modules/node-gyp/node_modules/which/bin/which.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/gcd67mjxz5b67qrd0isxr6hvay2k50w4-nodejs-22.21.1/bin/node"
node_modules/node-gyp/gyp/gyp: interpreter directive changed from "#!/bin/sh" to "/nix/store/ajqq0fg2winazdlc9w42qikqdf2hdrm9-bash-5.3p3/bin/sh"
node_modules/nopt/bin/nopt.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/gcd67mjxz5b67qrd0isxr6hvay2k50w4-nodejs-22.21.1/bin/node"
node_modules/prettier/bin/prettier.cjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/gcd67mjxz5b67qrd0isxr6hvay2k50w4-nodejs-22.21.1/bin/node"
node_modules/read-binary-file-arch/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/gcd67mjxz5b67qrd0isxr6hvay2k50w4-nodejs-22.21.1/bin/node"
node_modules/resolve/bin/resolve: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/gcd67mjxz5b67qrd0isxr6hvay2k50w4-nodejs-22.21.1/bin/node"
node_modules/rimraf/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/gcd67mjxz5b67qrd0isxr6hvay2k50w4-nodejs-22.21.1/bin/node"
node_modules/semver/bin/semver.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/gcd67mjxz5b67qrd0isxr6hvay2k50w4-nodejs-22.21.1/bin/node"
node_modules/tiny-async-pool/node_modules/semver/bin/semver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/gcd67mjxz5b67qrd0isxr6hvay2k50w4-nodejs-22.21.1/bin/node"
node_modules/tsconfig-paths/node_modules/json5/lib/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/gcd67mjxz5b67qrd0isxr6hvay2k50w4-nodejs-22.21.1/bin/node"
node_modules/tsx/dist/cli.mjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/gcd67mjxz5b67qrd0isxr6hvay2k50w4-nodejs-22.21.1/bin/node"
node_modules/typescript/bin/tsserver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/gcd67mjxz5b67qrd0isxr6hvay2k50w4-nodejs-22.21.1/bin/node"
node_modules/typescript/bin/tsc: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/gcd67mjxz5b67qrd0isxr6hvay2k50w4-nodejs-22.21.1/bin/node"
node_modules/which/bin/node-which: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/gcd67mjxz5b67qrd0isxr6hvay2k50w4-nodejs-22.21.1/bin/node"
Finished pnpmConfigHook
Running phase: buildPhase

> vesktop@1.6.4 build /nix/var/nix/builds/nix-1678-1325245197/source
> tsx scripts/build/build.mts

  • electron-builder  version=26.4.0 os=25.2.0
  • loaded configuration  file=package.json ("build" field)
  • writing effective config  file=dist/builder-effective-config.yaml
  • executing @electron/rebuild  electronVersion=38.7.2 arch=arm64 buildFromSource=false workspaceRoot=/nix/var/nix/builds/nix-1678-1325245197/source projectDir=./ appDir=./
  • installing native dependencies  arch=arm64
  • completed installing native dependencies
  • packaging       platform=darwin arch=arm64 electron=38.7.2 appOutDir=dist/mac-arm64
  • using custom unpacked Electron distribution  electronDist=
  • copying unpacked Electron  source=/nix/var/nix/builds/nix-1678-1325245197/source/Electron.app destination=/nix/var/nix/builds/nix-1678-1325245197/source/dist/mac-arm64/Electron.app
  • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/semver@7.7.1/node_modules/semver: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/semver@7.7.1/node_modules/semver/package.json'
  • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/js-yaml@4.1.0/node_modules/js-yaml: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/js-yaml@4.1.0/node_modules/js-yaml/package.json'
  • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/builder-util-runtime@9.3.1/node_modules/builder-util-runtime: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/builder-util-runtime@9.3.1/node_modules/builder-util-runtime/package.json'
  • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/sax@1.4.1/node_modules/sax: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/sax@1.4.1/node_modules/sax/package.json'
  • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/@vencord+venmic@6.1.0/node_modules/@vencord/venmic: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/@vencord+venmic@6.1.0/node_modules/@vencord/venmic/package.json'
  • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/node-addon-api@8.3.0/node_modules/node-addon-api: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/node-addon-api@8.3.0/node_modules/node-addon-api/package.json'
  • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/pkg-prebuilds@0.2.1/node_modules/pkg-prebuilds: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/pkg-prebuilds@0.2.1/node_modules/pkg-prebuilds/package.json'
  • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/emoji-regex@8.0.0/node_modules/emoji-regex: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/emoji-regex@8.0.0/node_modules/emoji-regex/package.json'
  • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/ansi-regex@5.0.1/node_modules/ansi-regex: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/ansi-regex@5.0.1/node_modules/ansi-regex/package.json'
  • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/ansi-regex@5.0.1/node_modules/ansi-regex: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/ansi-regex@5.0.1/node_modules/ansi-regex/package.json'
  • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/emoji-regex@8.0.0/node_modules/emoji-regex: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/emoji-regex@8.0.0/node_modules/emoji-regex/package.json'
  • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/ansi-regex@5.0.1/node_modules/ansi-regex: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/ansi-regex@5.0.1/node_modules/ansi-regex/package.json'
  • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/wrap-ansi@7.0.0/node_modules/wrap-ansi: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/wrap-ansi@7.0.0/node_modules/wrap-ansi/package.json'
  • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/ansi-regex@5.0.1/node_modules/ansi-regex: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/ansi-regex@5.0.1/node_modules/ansi-regex/package.json'
  • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/emoji-regex@8.0.0/node_modules/emoji-regex: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/emoji-regex@8.0.0/node_modules/emoji-regex/package.json'
  • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/ansi-regex@5.0.1/node_modules/ansi-regex: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/ansi-regex@5.0.1/node_modules/ansi-regex/package.json'
  • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/cmake-js@7.3.0/node_modules/cmake-js: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/cmake-js@7.3.0/node_modules/cmake-js/package.json'
  • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/node-api-headers@1.5.0/node_modules/node-api-headers: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/node-api-headers@1.5.0/node_modules/node-api-headers/package.json'
  • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/semver@7.7.1/node_modules/semver: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/semver@7.7.1/node_modules/semver/package.json'
  • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/url-join@4.0.1/node_modules/url-join: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/url-join@4.0.1/node_modules/url-join/package.json'
  • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/debug@4.4.0/node_modules/debug: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/debug@4.4.0/node_modules/debug/package.json'
  • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/rc@1.2.8/node_modules/rc: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/rc@1.2.8/node_modules/rc/package.json'
  • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/deep-extend@0.6.0/node_modules/deep-extend: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/deep-extend@0.6.0/node_modules/deep-extend/package.json'
  • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/strip-json-comments@2.0.1/node_modules/strip-json-comments: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/strip-json-comments@2.0.1/node_modules/strip-json-comments/package.json'
  • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/fs-extra@11.3.0/node_modules/fs-extra: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/fs-extra@11.3.0/node_modules/fs-extra/package.json'
  • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/memory-stream@1.0.0/node_modules/memory-stream: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/memory-stream@1.0.0/node_modules/memory-stream/package.json'
  • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/safe-buffer@5.2.1/node_modules/safe-buffer: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/safe-buffer@5.2.1/node_modules/safe-buffer/package.json'
  • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/minipass@5.0.0/node_modules/minipass: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/minipass@5.0.0/node_modules/minipass/package.json'
  • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/minipass@3.3.6/node_modules/minipass: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/minipass@3.3.6/node_modules/minipass/package.json'
  • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/minizlib@2.1.2/node_modules/minizlib: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/minizlib@2.1.2/node_modules/minizlib/package.json'
  • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/minipass@3.3.6/node_modules/minipass: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/minipass@3.3.6/node_modules/minipass/package.json'
  • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/safe-buffer@5.2.1/node_modules/safe-buffer: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/safe-buffer@5.2.1/node_modules/safe-buffer/package.json'
  • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/ansi-regex@5.0.1/node_modules/ansi-regex: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/ansi-regex@5.0.1/node_modules/ansi-regex/package.json'
  • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/emoji-regex@8.0.0/node_modules/emoji-regex: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/emoji-regex@8.0.0/node_modules/emoji-regex/package.json'
  • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/ansi-regex@5.0.1/node_modules/ansi-regex: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/ansi-regex@5.0.1/node_modules/ansi-regex/package.json'
  • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/emoji-regex@8.0.0/node_modules/emoji-regex: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/emoji-regex@8.0.0/node_modules/emoji-regex/package.json'
  • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/ansi-regex@5.0.1/node_modules/ansi-regex: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/ansi-regex@5.0.1/node_modules/ansi-regex/package.json'
  • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/emoji-regex@8.0.0/node_modules/emoji-regex: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/emoji-regex@8.0.0/node_modules/emoji-regex/package.json'
  • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/ansi-regex@5.0.1/node_modules/ansi-regex: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/ansi-regex@5.0.1/node_modules/ansi-regex/package.json'
  • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/ansi-regex@5.0.1/node_modules/ansi-regex: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/ansi-regex@5.0.1/node_modules/ansi-regex/package.json'
  • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/emoji-regex@8.0.0/node_modules/emoji-regex: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/emoji-regex@8.0.0/node_modules/emoji-regex/package.json'
  • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/ansi-regex@5.0.1/node_modules/ansi-regex: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/ansi-regex@5.0.1/node_modules/ansi-regex/package.json'
  • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/wrap-ansi@7.0.0/node_modules/wrap-ansi: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/wrap-ansi@7.0.0/node_modules/wrap-ansi/package.json'
  • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/ansi-regex@5.0.1/node_modules/ansi-regex: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/ansi-regex@5.0.1/node_modules/ansi-regex/package.json'
  • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/emoji-regex@8.0.0/node_modules/emoji-regex: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/emoji-regex@8.0.0/node_modules/emoji-regex/package.json'
  • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/ansi-regex@5.0.1/node_modules/ansi-regex: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/ansi-regex@5.0.1/node_modules/ansi-regex/package.json'
  • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/axios@1.7.9_debug@4.4.0/node_modules/axios: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/axios@1.7.9_debug@4.4.0/node_modules/axios/package.json'
  • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/proxy-from-env@1.1.0/node_modules/proxy-from-env: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/proxy-from-env@1.1.0/node_modules/proxy-from-env/package.json'
  • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/follow-redirects@1.15.9_debug@4.4.0/node_modules/follow-redirects: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/follow-redirects@1.15.9_debug@4.4.0/node_modules/follow-redirects/package.json'
  • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/debug@4.4.0/node_modules/debug: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/debug@4.4.0/node_modules/debug/package.json'
  • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/form-data@4.0.2/node_modules/form-data: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/form-data@4.0.2/node_modules/form-data/package.json'
  • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/semver@7.7.1/node_modules/semver: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/semver@7.7.1/node_modules/semver/package.json'
  • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/js-yaml@4.1.0/node_modules/js-yaml: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/js-yaml@4.1.0/node_modules/js-yaml/package.json'
  • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/builder-util-runtime@9.3.1/node_modules/builder-util-runtime: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/builder-util-runtime@9.3.1/node_modules/builder-util-runtime/package.json'
  • executing @electron/fuses  electronPath=dist/mac-arm64/vesktop.app
  • falling back to ad-hoc signature for macOS application code signing
  • signing         file=dist/mac-arm64/vesktop.app platform=darwin type=distribution identityName=- identityHash=none provisioningProfile=none
  ⨯ spawn codesign ENOENT  failedTask=build stackTrace=Error: spawn codesign ENOENT
    at Process.ChildProcess._handle.onexit (node:internal/child_process:285:19)
    at onErrorNT (node:internal/child_process:483:16)
    at processTicksAndRejections (node:internal/process/task_queues:90:21)
error: Cannot build '/nix/store/05sqb1vz1p57ahis7nslxad0gcq5z5i9-vesktop-1.6.4.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/zjsy52anh967rvz750mwv8ircfkasgw0-vesktop-1.6.4
       Last 25 log lines:
       >   • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/ansi-regex@5.0.1/node_modules/ansi-regex: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/ansi-regex@5.0.1/node_modules/ansi-regex/package.json'
       >   • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/emoji-regex@8.0.0/node_modules/emoji-regex: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/emoji-regex@8.0.0/node_modules/emoji-regex/package.json'
       >   • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/ansi-regex@5.0.1/node_modules/ansi-regex: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/ansi-regex@5.0.1/node_modules/ansi-regex/package.json'
       >   • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/ansi-regex@5.0.1/node_modules/ansi-regex: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/ansi-regex@5.0.1/node_modules/ansi-regex/package.json'
       >   • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/emoji-regex@8.0.0/node_modules/emoji-regex: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/emoji-regex@8.0.0/node_modules/emoji-regex/package.json'
       >   • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/ansi-regex@5.0.1/node_modules/ansi-regex: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/ansi-regex@5.0.1/node_modules/ansi-regex/package.json'
       >   • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/wrap-ansi@7.0.0/node_modules/wrap-ansi: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/wrap-ansi@7.0.0/node_modules/wrap-ansi/package.json'
       >   • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/ansi-regex@5.0.1/node_modules/ansi-regex: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/ansi-regex@5.0.1/node_modules/ansi-regex/package.json'
       >   • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/emoji-regex@8.0.0/node_modules/emoji-regex: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/emoji-regex@8.0.0/node_modules/emoji-regex/package.json'
       >   • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/ansi-regex@5.0.1/node_modules/ansi-regex: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/ansi-regex@5.0.1/node_modules/ansi-regex/package.json'
       >   • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/axios@1.7.9_debug@4.4.0/node_modules/axios: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/axios@1.7.9_debug@4.4.0/node_modules/axios/package.json'
       >   • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/proxy-from-env@1.1.0/node_modules/proxy-from-env: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/proxy-from-env@1.1.0/node_modules/proxy-from-env/package.json'
       >   • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/follow-redirects@1.15.9_debug@4.4.0/node_modules/follow-redirects: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/follow-redirects@1.15.9_debug@4.4.0/node_modules/follow-redirects/package.json'
       >   • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/debug@4.4.0/node_modules/debug: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/debug@4.4.0/node_modules/debug/package.json'
       >   • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/form-data@4.0.2/node_modules/form-data: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/form-data@4.0.2/node_modules/form-data/package.json'
       >   • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/semver@7.7.1/node_modules/semver: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/semver@7.7.1/node_modules/semver/package.json'
       >   • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/js-yaml@4.1.0/node_modules/js-yaml: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/js-yaml@4.1.0/node_modules/js-yaml/package.json'
       >   • Failed to read package.json for /nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/builder-util-runtime@9.3.1/node_modules/builder-util-runtime: ENOENT: no such file or directory, open '/nix/var/nix/builds/nix-1678-1325245197/source/node_modules/.pnpm/builder-util-runtime@9.3.1/node_modules/builder-util-runtime/package.json'
       >   • executing @electron/fuses  electronPath=dist/mac-arm64/vesktop.app
       >   • falling back to ad-hoc signature for macOS application code signing
       >   • signing         file=dist/mac-arm64/vesktop.app platform=darwin type=distribution identityName=- identityHash=none provisioningProfile=none
       >   ⨯ spawn codesign ENOENT  failedTask=build stackTrace=Error: spawn codesign ENOENT
       >     at Process.ChildProcess._handle.onexit (node:internal/child_process:285:19)
       >     at onErrorNT (node:internal/child_process:483:16)
       >     at processTicksAndRejections (node:internal/process/task_queues:90:21)
       For full logs, run:
         nix-store -l /nix/store/05sqb1vz1p57ahis7nslxad0gcq5z5i9-vesktop-1.6.4.drv
error: Cannot build '/nix/store/20pdiklvkrqj9w6d4f8lmskibn6rnni0-home-manager-applications.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/gwcqar6icw6qcs29jh3fj7g892lgdmaq-home-manager-applications
error: Cannot build '/nix/store/d2bkl497m6cx2wx4hah8bannl13y6d5a-home-manager-fonts.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/banv9b6jqvy65yryw4y2xdya9b6v9l2m-home-manager-fonts
error: Cannot build '/nix/store/z7w0y9w0wy1mzxbwqmnqn5wjcs9fsxxg-home-manager-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ffd3656cn7801pra0anlfzzan0vr095j-home-manager-path
error: Cannot build '/nix/store/7czb8j27kabavyjvw5yxf19pjkpsgrjm-home-manager-generation.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/zyw1pfa4m80nnyc7gk6gnpc4gqbyna4d-home-manager-generation
error: Cannot build '/nix/store/5cnhvv3sk5hfr9ikm6cvawwzl7ypkcp7-activation-speelbarrow.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/wx02pf3qnzs4b8zmmlq923n0qx25nijx-activation-speelbarrow
error: Cannot build '/nix/store/pw72wlndzrq43ynkd0pqwzzmn5a55cmg-darwin-system-25.11.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/0gkp7sfn5r75qi0w22mqlwj3w8jak2ip-darwin-system-25.11
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.2.0, macOS 26.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.2+1`
 - channels(root): `"darwin-25.11.tar.gz, home-manager-25.11.tar.gz, nixpkgs-25.11-darwin"`
 - nixpkgs: `/nix/store/ghvgyb0pimzbrz9c6xyf2v5v2g1gfq8d-nixpkgs-25.11-darwin/nixpkgs`

### Notify maintainers

@getchoo @Scrumplex @vgskye @pluiedev

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/484618
