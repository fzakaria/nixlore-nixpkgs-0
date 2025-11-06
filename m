From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] typespec: 1.4.0 -> 1.5.0
Date: Thu, 06 Nov 2025 15:09:42 +0000
Message-ID: <450209.r3428711275@nixpkgs.nixlore.dev>
In-Reply-To: <450209@nixpkgs.nixlore.dev>
References: <450209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450209#pullrequestreview-3428711275
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for update! LGTM 👍
```console
> nix run github:PauKaifler/nixpkgs/90f27bddee04652a186b20855f85f3258ce22372#typespec -- init

✔ Select a project template: Generic REST API
✔ Enter a project name: cdtemp.replace-quintet.88f
✔ What emitters do you want to use?: @typespec/openapi3

⚠ Dependencies installed
No package manager spec found, defaulted to npm latest version. Please set devEngines.packageManager or packageManager in your package.json.

success: Project initialized!
Run tsp compile . to build the project.

> nix run github:PauKaifler/nixpkgs/90f27bddee04652a186b20855f85f3258ce22372#typespec -- info
Module: /tmp/cdtemp.replace-quintet.88f/node_modules/@typespec/compiler/dist/src/core/cli/actions/info.js
User Config: /tmp/cdtemp.replace-quintet.88f/tspconfig.yaml
-----------
outputDir: "{cwd}/tsp-output"
projectRoot: /tmp/cdtemp.replace-quintet.88f
emit:
  - "@typespec/openapi3"
options:
  "@typespec/openapi3":
    emitter-output-dir: "{output-dir}/schema"
    openapi-versions:
      - 3.1.0

-----------
```
---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 450209`
Commit: `90f27bddee04652a186b20855f85f3258ce22372`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- typespec

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- typespec

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- typespec

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- typespec

Reviewed-by: kachick <kachick@users.noreply.github.com>
