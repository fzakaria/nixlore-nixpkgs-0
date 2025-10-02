From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] typescript: 5.9.2 -> 5.9.3 after using GitHub source again
Date: Thu, 02 Oct 2025 15:35:29 +0000
Message-ID: <447976.c3361898956@nixpkgs.nixlore.dev>
In-Reply-To: <447976@nixpkgs.nixlore.dev>
References: <447976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447976#issuecomment-3361898956
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>It would be nice to keep a maintainer

I understand your concern about keeping a maintainer.
But please allow me to step down from maintaining this package.
My reasons are already written in the first PR, #411350.
```
Since these fixes required some specific updates in recent versions, and because this package seems to be orphaned, I've temporarily added myself as a maintainer. I'm happy to step aside if another maintainer wants to take over.
```
---

NOTE:

When I ran nixpkgs-review on GHA, the `x86_64-linux` results seemed flaky.
The cause appears to be insufficient disk space.
These rebuilds required almost 23 GiB, which nearly consumed all of the initial free space on the ubuntu-24.04 runner.
After manually freeing up disk space, the reviewing tasks could be completed.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 447976`
Commit: `c2cf235b185b46f1fa9f9137e89099c95de5a75c`

---
### `x86_64-linux`

  :white_check_mark: 26 packages built:

- ags_1
- angular-language-server
- autobrr
- decibels
- element-desktop
- gnomeExtensions.pop-shell
- haskellPackages.aeson-typescript
- haskellPackages.aeson-typescript.doc
- haskellPackages.servant-typescript
- haskellPackages.servant-typescript.doc
- ignition
- imgbrd-grabber
- kdePackages.karousel
- mqtt-explorer
- nodePackages.ts-node
- nodePackages.tsun
- nodePackages_latest.ts-node
- nodePackages_latest.tsun
- opcua-commander
- spectral-language-server
- typescript
- typescript-language-server
- vscode-css-languageserver
- vscode-json-languageserver
- weylus
- ycmd

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 447976`
Commit: `c2cf235b185b46f1fa9f9137e89099c95de5a75c`

---
### `aarch64-linux`

  :white_check_mark: 26 packages built:

- ags_1
- angular-language-server
- autobrr
- decibels
- element-desktop
- gnomeExtensions.pop-shell
- haskellPackages.aeson-typescript
- haskellPackages.aeson-typescript.doc
- haskellPackages.servant-typescript
- haskellPackages.servant-typescript.doc
- ignition
- imgbrd-grabber
- kdePackages.karousel
- mqtt-explorer
- nodePackages.ts-node
- nodePackages.tsun
- nodePackages_latest.ts-node
- nodePackages_latest.tsun
- opcua-commander
- spectral-language-server
- typescript
- typescript-language-server
- vscode-css-languageserver
- vscode-json-languageserver
- weylus
- ycmd

---
### `x86_64-darwin`

  :white_check_mark: 21 packages built:

- angular-language-server
- autobrr
- element-desktop
- haskellPackages.aeson-typescript
- haskellPackages.aeson-typescript.doc
- haskellPackages.servant-typescript
- haskellPackages.servant-typescript.doc
- imgbrd-grabber
- mqtt-explorer
- nodePackages.ts-node
- nodePackages.tsun
- nodePackages_latest.ts-node
- nodePackages_latest.tsun
- opcua-commander
- spectral-language-server
- typescript
- typescript-language-server
- vscode-css-languageserver
- vscode-json-languageserver
- weylus
- ycmd

---
### `aarch64-darwin`

  :white_check_mark: 21 packages built:

- angular-language-server
- autobrr
- element-desktop
- haskellPackages.aeson-typescript
- haskellPackages.aeson-typescript.doc
- haskellPackages.servant-typescript
- haskellPackages.servant-typescript.doc
- imgbrd-grabber
- mqtt-explorer
- nodePackages.ts-node
- nodePackages.tsun
- nodePackages_latest.ts-node
- nodePackages_latest.tsun
- opcua-commander
- spectral-language-server
- typescript
- typescript-language-server
- vscode-css-languageserver
- vscode-json-languageserver
- weylus
- ycmd
