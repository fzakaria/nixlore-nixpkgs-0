From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eas-cli: 16.32.0 -> 18.0.1
Date: Thu, 19 Feb 2026 23:53:25 +0000
Message-ID: <489822.c3930785737@nixpkgs.nixlore.dev>
In-Reply-To: <489822@nixpkgs.nixlore.dev>
References: <489822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489822#issuecomment-3930785737
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 489822`
Commit: [`0cf044739c513efd9657cf907b2df0831ce96126`](https://github.com/NixOS/nixpkgs/commit/0cf044739c513efd9657cf907b2df0831ce96126) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0cf044739c513efd9657cf907b2df0831ce96126..pull/489822/head))
Merge: [`ed38650928ce5259d46d5dae7bbdffa9168690aa`](https://github.com/NixOS/nixpkgs/commit/ed38650928ce5259d46d5dae7bbdffa9168690aa)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/22205016849

---
### `x86_64-linux`

  :x: 1 package failed to build:

- eas-cli

---

Error logs: `x86_64-linux`

eas-cli
<pre>$ rimraf build/commandUtils/new/templates &amp;&amp; mkdir -p build/commandUtils/new &amp;&amp; cp -r src/commandUtils/new/templates build/commandUtils/new
lerna ERR! yarn run build exited 127 in &#x27;@expo/build-tools&#x27;
lerna ERR! yarn run build stdout:
$ yarn gql
$ gql.tada generate-schema ${API_SERVER_URL:-https://api.expo.dev}/graphql --output ./schema.graphql &amp;&amp; gql.tada generate-output
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
lerna ERR! yarn run build stderr:
warning You don&#x27;t appear to have an internet connection. Try the --offline flag to use the cache for registry queries.
warning package.json: License should be a valid SPDX license expression
warning package.json: &quot;dependencies&quot; has dependency &quot;uuid&quot; with range &quot;9.0.1&quot; that collides with a dependency in &quot;devDependencies&quot; of the same name with version &quot;^9.0.1&quot;
warning You don&#x27;t appear to have an internet connection. Try the --offline flag to use the cache for registry queries.
warning package.json: License should be a valid SPDX license expression
warning package.json: &quot;dependencies&quot; has dependency &quot;uuid&quot; with range &quot;9.0.1&quot; that collides with a dependency in &quot;devDependencies&quot; of the same name with version &quot;^9.0.1&quot;
/bin/sh: gql.tada: not found
error Command failed with exit code 127.
error Command failed with exit code 127.
lerna ERR! yarn run build exited 127 in &#x27;@expo/build-tools&#x27;
error Command failed with exit code 127.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- eas-cli

---

Error logs: `aarch64-linux`

eas-cli
<pre>$ rimraf build/commandUtils/new/templates &amp;&amp; mkdir -p build/commandUtils/new &amp;&amp; cp -r src/commandUtils/new/templates build/commandUtils/new
lerna ERR! yarn run build exited 127 in &#x27;@expo/build-tools&#x27;
lerna ERR! yarn run build stdout:
$ yarn gql
$ gql.tada generate-schema ${API_SERVER_URL:-https://api.expo.dev}/graphql --output ./schema.graphql &amp;&amp; gql.tada generate-output
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
lerna ERR! yarn run build stderr:
warning You don&#x27;t appear to have an internet connection. Try the --offline flag to use the cache for registry queries.
warning package.json: License should be a valid SPDX license expression
warning package.json: &quot;dependencies&quot; has dependency &quot;uuid&quot; with range &quot;9.0.1&quot; that collides with a dependency in &quot;devDependencies&quot; of the same name with version &quot;^9.0.1&quot;
warning You don&#x27;t appear to have an internet connection. Try the --offline flag to use the cache for registry queries.
warning package.json: License should be a valid SPDX license expression
warning package.json: &quot;dependencies&quot; has dependency &quot;uuid&quot; with range &quot;9.0.1&quot; that collides with a dependency in &quot;devDependencies&quot; of the same name with version &quot;^9.0.1&quot;
/bin/sh: gql.tada: not found
error Command failed with exit code 127.
error Command failed with exit code 127.
lerna ERR! yarn run build exited 127 in &#x27;@expo/build-tools&#x27;
error Command failed with exit code 127.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- eas-cli

---

Error logs: `aarch64-darwin`

eas-cli
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing yarnBuildHook
yarn run v1.22.22
$ lerna run build
lerna notice cli v9.0.3
lerna info Executing command in 13 packages: &quot;yarn run build&quot;
lerna info run Ran npm script &#x27;build&#x27; in &#x27;eas-build-cache-provider&#x27; in 0.9s:
$ tsc --project tsconfig.build.json
lerna ERR! yarn run build exited 126 in &#x27;@expo/downloader&#x27;
lerna ERR! yarn run build stdout:
$ tsc
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
lerna ERR! yarn run build stderr:
warning package.json: License should be a valid SPDX license expression
/bin/sh: /nix/build/nix-3473-3618622229/source/packages/downloader/node_modules/.bin/tsc: /usr/bin/env: bad interpreter: Operation not permitted
error Command failed with exit code 126.
lerna ERR! yarn run build exited 126 in &#x27;@expo/downloader&#x27;
error Command failed with exit code 126.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.</pre>
