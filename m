From: "MikaelSiidorow" <MikaelSiidorow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-cli: pin azure-mgmt-resource-deployments to 1.0.0b1
Date: Thu, 05 Nov 2026 11:48:29 +0000
Message-ID: <583568.c6657212970@nixpkgs.nixlore.dev>
In-Reply-To: <583568@nixpkgs.nixlore.dev>
References: <583568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583568#issuecomment-6657212970
X-GitHub-Login: MikaelSiidorow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 583568`
Commit: `3731d821148847cf9e5db2181988b28f68700c2b`

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- vscode-extensions.ms-azuretools.vscode-bicep

  ✅ 3 packages built:

- azure-cli
- azure-mcp
- aks-mcp-server

The `vscode-bicep` failure is unrelated: its dependency `bicep` 0.47.16 isn't cached for aarch64-darwin, and building it locally fails two `DeploymentRendererTests` that expect `0.3s` but get `0,3s` under my machine's decimal-comma locale.
