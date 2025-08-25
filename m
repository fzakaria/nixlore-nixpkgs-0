From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.05] dotnet-sdk_10: 10.0.0-preview.6 -> 10.0.0-preview.7
Date: Mon, 25 Aug 2025 00:44:53 +0000
Message-ID: <436593.c3218513747@nixpkgs.nixlore.dev>
In-Reply-To: <436593@nixpkgs.nixlore.dev>
References: <436593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436593#issuecomment-3218513747
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#436593](https://github.com/NixOS/nixpkgs/pull/436593)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 436593`
Commit: [`64694d3f2bd727e7e944bc24fa8cc007af23d22e`](https://github.com/NixOS/nixpkgs/commit/64694d3f2bd727e7e944bc24fa8cc007af23d22e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/64694d3f2bd727e7e944bc24fa8cc007af23d22e..pull/436593/head))
Merge: [`3f44883cf1b3490cb744af99f148add27d124620`](https://github.com/NixOS/nixpkgs/commit/3f44883cf1b3490cb744af99f148add27d124620)

Logs: https://github.com/corngood/nixpkgs-review-gha/actions/runs/17194639659

---
### `x86_64-linux`

  :white_check_mark: 11 packages built:

- dotnet-aspnetcore_10 (dotnetCorePackages.aspnetcore_10_0, dotnetCorePackages.dotnet_10.aspnetcore)
- dotnet-aspnetcore_10.man (dotnetCorePackages.aspnetcore_10_0.man, dotnetCorePackages.dotnet_10.aspnetcore.man)
- dotnet-runtime_10 (dotnetCorePackages.dotnet_10.runtime, dotnetCorePackages.runtime_10_0)
- dotnet-runtime_10.man (dotnetCorePackages.dotnet_10.runtime.man, dotnetCorePackages.runtime_10_0.man)
- dotnet-sdk_10 (dotnetCorePackages.dotnet_10.sdk, dotnetCorePackages.sdk_10_0, dotnetCorePackages.sdk_10_0-source, dotnetCorePackages.sdk_10_0_1xx)
- dotnet-sdk_10.man (dotnetCorePackages.dotnet_10.sdk.man, dotnetCorePackages.sdk_10_0-source.man, dotnetCorePackages.sdk_10_0.man, dotnetCorePackages.sdk_10_0_1xx.man)
- dotnetCorePackages.aspnetcore_10_0-bin
- dotnetCorePackages.dotnet_10.vmr
- dotnetCorePackages.dotnet_10.vmr.man
- dotnetCorePackages.runtime_10_0-bin
- dotnetCorePackages.sdk_10_0-bin (dotnetCorePackages.sdk_10_0_1xx-bin)

---
### `aarch64-linux`

  :white_check_mark: 11 packages built:

- dotnet-aspnetcore_10 (dotnetCorePackages.aspnetcore_10_0, dotnetCorePackages.dotnet_10.aspnetcore)
- dotnet-aspnetcore_10.man (dotnetCorePackages.aspnetcore_10_0.man, dotnetCorePackages.dotnet_10.aspnetcore.man)
- dotnet-runtime_10 (dotnetCorePackages.dotnet_10.runtime, dotnetCorePackages.runtime_10_0)
- dotnet-runtime_10.man (dotnetCorePackages.dotnet_10.runtime.man, dotnetCorePackages.runtime_10_0.man)
- dotnet-sdk_10 (dotnetCorePackages.dotnet_10.sdk, dotnetCorePackages.sdk_10_0, dotnetCorePackages.sdk_10_0-source, dotnetCorePackages.sdk_10_0_1xx)
- dotnet-sdk_10.man (dotnetCorePackages.dotnet_10.sdk.man, dotnetCorePackages.sdk_10_0-source.man, dotnetCorePackages.sdk_10_0.man, dotnetCorePackages.sdk_10_0_1xx.man)
- dotnetCorePackages.aspnetcore_10_0-bin
- dotnetCorePackages.dotnet_10.vmr
- dotnetCorePackages.dotnet_10.vmr.man
- dotnetCorePackages.runtime_10_0-bin
- dotnetCorePackages.sdk_10_0-bin (dotnetCorePackages.sdk_10_0_1xx-bin)

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- dotnet-aspnetcore_10 (dotnetCorePackages.aspnetcore_10_0, dotnetCorePackages.aspnetcore_10_0-bin)
- dotnet-runtime_10 (dotnetCorePackages.runtime_10_0, dotnetCorePackages.runtime_10_0-bin)
- dotnet-sdk_10 (dotnetCorePackages.sdk_10_0, dotnetCorePackages.sdk_10_0-bin, dotnetCorePackages.sdk_10_0-source, dotnetCorePackages.sdk_10_0_1xx, dotnetCorePackages.sdk_10_0_1xx-bin)

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 8 packages failed to build:

- dotnet-aspnetcore_10 (dotnetCorePackages.aspnetcore_10_0, dotnetCorePackages.dotnet_10.aspnetcore)
- dotnet-aspnetcore_10.man (dotnetCorePackages.aspnetcore_10_0.man, dotnetCorePackages.dotnet_10.aspnetcore.man)
- dotnet-runtime_10 (dotnetCorePackages.dotnet_10.runtime, dotnetCorePackages.runtime_10_0)
- dotnet-runtime_10.man (dotnetCorePackages.dotnet_10.runtime.man, dotnetCorePackages.runtime_10_0.man)
- dotnet-sdk_10 (dotnetCorePackages.dotnet_10.sdk, dotnetCorePackages.sdk_10_0, dotnetCorePackages.sdk_10_0-source, dotnetCorePackages.sdk_10_0_1xx)
- dotnet-sdk_10.man (dotnetCorePackages.dotnet_10.sdk.man, dotnetCorePackages.sdk_10_0-source.man, dotnetCorePackages.sdk_10_0.man, dotnetCorePackages.sdk_10_0_1xx.man)
- dotnetCorePackages.dotnet_10.vmr
- dotnetCorePackages.dotnet_10.vmr.man

  :white_check_mark: 3 packages built:

- dotnetCorePackages.aspnetcore_10_0-bin
- dotnetCorePackages.runtime_10_0-bin
- dotnetCorePackages.sdk_10_0-bin (dotnetCorePackages.sdk_10_0_1xx-bin)
