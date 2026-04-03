From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nhost-cli: 1.31.3 -> 1.42.1
Date: Fri, 03 Apr 2026 14:36:25 +0000
Message-ID: <505710.c4183742678@nixpkgs.nixlore.dev>
In-Reply-To: <505710@nixpkgs.nixlore.dev>
References: <505710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505710#issuecomment-4183742678
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 505710`
Commit: [`90f0af71f27f3baa60054a1a4e23782754dffb9d`](https://github.com/NixOS/nixpkgs/commit/90f0af71f27f3baa60054a1a4e23782754dffb9d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/90f0af71f27f3baa60054a1a4e23782754dffb9d..pull/505710/head))
Merge: [`ec96fe32368dee0c11ff46abfce62f2b421a6587`](https://github.com/NixOS/nixpkgs/commit/ec96fe32368dee0c11ff46abfce62f2b421a6587)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/23949665182

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-505710-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/95yvcg279f5774cq87pi8nh0v7dgcrz6-nhost-cli-1.42.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-505710-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/wninzp10vvsjw7lha6n64ik51mag160z-nhost-cli-1.42.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nhost-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nhost-cli

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- nhost-cli

---

Error logs: `x86_64-darwin`

nhost-cli
<pre>Building subPackage ./mcp/tools/cloud
Building subPackage ./mcp/tools/docs
Building subPackage ./mcp/tools/project
Building subPackage ./mcp/tools/schemas
Building subPackage ./nhostclient/graphql
Building subPackage ./pkg/docssearch
Building subPackage ./pkg/frontmatter
Building subPackage ./project
Building subPackage ./project/env
Building subPackage ./software
Building subPackage ./ssl
Building subPackage ./system
buildPhase completed in 3 minutes 19 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
--- FAIL: TestStartCallbackServer (0.01s)
    wf_login_test.go:179: failed to start callback server: failed to start callback server: listen tcp 127.0.0.1:0: bind: operation not permitted
FAIL
FAIL	github.com/nhost/nhost/cli/clienv	0.849s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- nhost-cli

---

Error logs: `aarch64-darwin`

nhost-cli
<pre>Building subPackage ./mcp/tools/cloud
Building subPackage ./mcp/tools/docs
Building subPackage ./mcp/tools/project
Building subPackage ./mcp/tools/schemas
Building subPackage ./nhostclient/graphql
Building subPackage ./pkg/docssearch
Building subPackage ./pkg/frontmatter
Building subPackage ./project
Building subPackage ./project/env
Building subPackage ./software
Building subPackage ./ssl
Building subPackage ./system
buildPhase completed in 1 minutes 49 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
--- FAIL: TestStartCallbackServer (0.00s)
    wf_login_test.go:179: failed to start callback server: failed to start callback server: listen tcp 127.0.0.1:0: bind: operation not permitted
FAIL
FAIL	github.com/nhost/nhost/cli/clienv	0.024s
FAIL</pre>
