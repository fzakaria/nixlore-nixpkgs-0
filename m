From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] wasm-pack: 0.14.0 -> 0.15.0
Date: Fri, 15 May 2026 16:14:27 +0000
Message-ID: <520463.c4461404539@nixpkgs.nixlore.dev>
In-Reply-To: <520463@nixpkgs.nixlore.dev>
References: <520463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520463#issuecomment-4461404539
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520463`
Commit: [`9ae2bc82b9dbe3df73c6e3c2dd0a8c8189b138e3`](https://github.com/NixOS/nixpkgs/commit/9ae2bc82b9dbe3df73c6e3c2dd0a8c8189b138e3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9ae2bc82b9dbe3df73c6e3c2dd0a8c8189b138e3..pull/520463/head))
Merge: [`b0c830585a23941f09465842f16fe8e4a4c974fe`](https://github.com/NixOS/nixpkgs/commit/b0c830585a23941f09465842f16fe8e4a4c974fe)

Logs: https://github.com/Hythera/nixpkgs-review-gha/actions/runs/25922143104

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- ente-desktop
- ente-web
- pagefind

  :white_check_mark: 12 packages built:

- fluffychat-web
- fluffychat-web.pubcache
- lldap
- lldap-cli
- perseus-cli
- teleport (teleport_18)
- teleport.client (teleport_18.client)
- teleport_17
- teleport_17.client
- tpsecore
- wasm-pack
- yaak

---

Error logs: `x86_64-linux`

ente-desktop
<pre>/build/source/web /build/source/desktop
Executing yarnConfigHook
Validating consistency between /build/source/web/yarn.lock and /nix/store/v8w6qgga76fss2i6q1vnqgad1bl3fihl-ente-desktop-1.7.21-web-offline-cache/yarn.lock
yarn config v1.22.22
success Set &quot;yarn-offline-mirror&quot; to &quot;/nix/store/v8w6qgga76fss2i6q1vnqgad1bl3fihl-ente-desktop-1.7.21-web-offline-cache&quot;.
Done in 0.28s.
yarn install v1.22.22
[1/4] Resolving packages...
[2/4] Fetching packages...
[3/4] Linking dependencies...
warning &quot;workspace-aggregator-ccf82118-803b-4e7b-b653-db6e49d813d2 &gt; ensu &gt; @hugeicons/react@1.1.4&quot; has unmet peer dependency &quot;react@&gt;=16.0.0&quot;.
warning &quot;workspace-aggregator-ccf82118-803b-4e7b-b653-db6e49d813d2 &gt; ensu &gt; react-markdown@9.1.0&quot; has unmet peer dependency &quot;react@&gt;=18&quot;.
warning &quot;workspace-aggregator-ccf82118-803b-4e7b-b653-db6e49d813d2 &gt; ensu &gt; react-virtuoso@4.18.1&quot; has unmet peer dependency &quot;react@&gt;=16 || &gt;=17 || &gt;= 18 || &gt;= 19&quot;.
warning &quot;workspace-aggregator-ccf82118-803b-4e7b-b653-db6e49d813d2 &gt; ensu &gt; react-virtuoso@4.18.1&quot; has unmet peer dependency &quot;react-dom@&gt;=16 || &gt;=17 || &gt;= 18 || &gt;=19&quot;.
warning &quot;workspace-aggregator-ccf82118-803b-4e7b-b653-db6e49d813d2 &gt; photos &gt; react-leaflet@5.0.0&quot; has unmet peer dependency &quot;leaflet@^1.9.0&quot;.
warning &quot;workspace-aggregator-ccf82118-803b-4e7b-b653-db6e49d813d2 &gt; share &gt; hugeicons-react@0.3.0&quot; has unmet peer dependency &quot;react@&gt;=16.0.0&quot;.
warning &quot;workspace-aggregator-ccf82118-803b-4e7b-b653-db6e49d813d2 &gt; ente-wasm &gt; vite-plugin-wasm@3.5.0&quot; has unmet peer dependency &quot;vite@^2 || ^3 || ^4 || ^5 || ^6 || ^7&quot;.
warning &quot;workspace-aggregator-ccf82118-803b-4e7b-b653-db6e49d813d2 &gt; photos &gt; react-leaflet &gt; @react-leaflet/core@3.0.0&quot; has unmet peer dependency &quot;leaflet@^1.9.0&quot;.
error Error: ENOSPC: no space left on device, copyfile &#x27;/build/tmp.CmFyjIGdHY/.cache/yarn/v6/npm-find-up-5.0.0-integrity/node_modules/find-up/license&#x27; -&gt; &#x27;/build/source/web/node_modules/find-up/license&#x27;
info Visit https://yarnpkg.com/en/docs/cli/install for documentation about this command.</pre>

ente-web
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Executing yarnConfigHook
Validating consistency between /build/source/web/yarn.lock and /nix/store/19c026b1wlh4pzrhibkmza086rf7dpb2-offline/yarn.lock
yarn config v1.22.22
success Set &quot;yarn-offline-mirror&quot; to &quot;/nix/store/19c026b1wlh4pzrhibkmza086rf7dpb2-offline&quot;.
Done in 0.29s.
yarn install v1.22.22
[1/4] Resolving packages...
[2/4] Fetching packages...
[3/4] Linking dependencies...
warning &quot;workspace-aggregator-63b807c1-6860-4f0d-845e-dab846b3d7ec &gt; photos &gt; react-leaflet@5.0.0&quot; has unmet peer dependency &quot;leaflet@^1.9.0&quot;.
warning &quot;workspace-aggregator-63b807c1-6860-4f0d-845e-dab846b3d7ec &gt; share &gt; hugeicons-react@0.3.0&quot; has unmet peer dependency &quot;react@&gt;=16.0.0&quot;.
warning &quot;workspace-aggregator-63b807c1-6860-4f0d-845e-dab846b3d7ec &gt; ente-wasm &gt; vite-plugin-wasm@3.5.0&quot; has unmet peer dependency &quot;vite@^2 || ^3 || ^4 || ^5 || ^6 || ^7&quot;.
warning &quot;workspace-aggregator-63b807c1-6860-4f0d-845e-dab846b3d7ec &gt; photos &gt; react-leaflet &gt; @react-leaflet/core@3.0.0&quot; has unmet peer dependency &quot;leaflet@^1.9.0&quot;.
error Error: ENOSPC: no space left on device, copyfile &#x27;/build/tmp.gxe48Xripo/.cache/yarn/v6/npm-@mui-icons-material-7.3.4-a273879765c369a1865a2eeb1240d71db3e6da19/node_modules/@mui/icons-material/esm/DirectionsBusOutlined.d.ts&#x27; -&gt; &#x27;/build/source/web/node_modules/@mui/icons-material/esm/DirectionsBusOutlined.d.ts&#x27;
info Visit https://yarnpkg.com/en/docs/cli/install for documentation about this command.</pre>

pagefind
<pre>538 | pub fn stems_from_term(term: &amp;str) -&gt; Vec&lt;Cow&lt;str&gt;&gt; {
    |                              ^^^^         ^^^^^^^^ the same lifetime is hidden here
    |                              |
    |                              the lifetime is elided here
    |
    = help: the same lifetime is referred to in inconsistent ways, making the signature confusing
    = note: `#[warn(mismatched_lifetime_syntaxes)]` on by default
help: use `&#x27;_` for type paths
    |
538 | pub fn stems_from_term(term: &amp;str) -&gt; Vec&lt;Cow&lt;&#x27;_, str&gt;&gt; {
    |                                               +++

    Finished `release` profile [optimized] target(s) in 6.09s
[INFO]: found wasm-opt at &quot;/nix/store/dldyjf7syanmi13la2p73z999bc1dlzh-binaryen-126/bin/wasm-opt&quot;
[INFO]: Optimizing wasm binaries with `wasm-opt`...
Error: No space left on device (os error 28)
To disable `wasm-opt`, add `wasm-opt = false` to your package metadata in your `Cargo.toml`.
Caused by: No space left on device (os error 28)
To disable `wasm-opt`, add `wasm-opt = false` to your package metadata in your `Cargo.toml`.</pre>

---
### `aarch64-linux`

  :white_check_mark: 15 packages built:

- ente-desktop
- ente-web
- fluffychat-web
- fluffychat-web.pubcache
- lldap
- lldap-cli
- pagefind
- perseus-cli
- teleport (teleport_18)
- teleport.client (teleport_18.client)
- teleport_17
- teleport_17.client
- tpsecore
- wasm-pack
- yaak

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 9 packages built:

- ente-web
- pagefind
- perseus-cli
- teleport (teleport_18)
- teleport.client (teleport_18.client)
- teleport_17
- teleport_17.client
- wasm-pack
- yaak

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 9 packages built:

- ente-web
- pagefind
- perseus-cli
- teleport (teleport_18)
- teleport.client (teleport_18.client)
- teleport_17
- teleport_17.client
- wasm-pack
- yaak
