From: "corngood-bot" <corngood-bot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] HACK: testing segfault in dotnetCorePackages.dotnet_10.vmr
Date: Thu, 28 Aug 2025 13:16:31 +0000
Message-ID: <437620.c3233469107@nixpkgs.nixlore.dev>
In-Reply-To: <437620@nixpkgs.nixlore.dev>
References: <437620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437620#issuecomment-3233469107
X-GitHub-Login: corngood-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 437620`
Commit: [`30e19ecf0ab94660a85f25dbd33be4625649c150`](https://github.com/NixOS/nixpkgs/commit/30e19ecf0ab94660a85f25dbd33be4625649c150) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/30e19ecf0ab94660a85f25dbd33be4625649c150..pull/437620/head))
Merge: [`8225f910655a055534135719f8418fc8acc80605`](https://github.com/NixOS/nixpkgs/commit/8225f910655a055534135719f8418fc8acc80605)

Logs: https://github.com/corngood/nixpkgs-review-gha/actions/runs/17296842345

---
### `x86_64-linux`

  :x: 7 packages failed to build:

- dotnet-aspnetcore_10 (dotnetCorePackages.aspnetcore_10_0, dotnetCorePackages.dotnet_10.aspnetcore)
- dotnet-aspnetcore_10.man (dotnetCorePackages.aspnetcore_10_0.man, dotnetCorePackages.dotnet_10.aspnetcore.man)
- dotnet-runtime_10 (dotnetCorePackages.dotnet_10.runtime, dotnetCorePackages.runtime_10_0)
- dotnet-runtime_10.man (dotnetCorePackages.dotnet_10.runtime.man, dotnetCorePackages.runtime_10_0.man)
- dotnet-sdk_10 (dotnetCorePackages.dotnet_10.sdk, dotnetCorePackages.sdk_10_0, dotnetCorePackages.sdk_10_0-source, dotnetCorePackages.sdk_10_0_1xx)
- dotnet-sdk_10.man (dotnetCorePackages.dotnet_10.sdk.man, dotnetCorePackages.sdk_10_0-source.man, dotnetCorePackages.sdk_10_0.man, dotnetCorePackages.sdk_10_0_1xx.man)
- roslyn-ls

  :white_check_mark: 3 packages built:

- dotnetCorePackages.dotnet_10.vmr
- dotnetCorePackages.dotnet_10.vmr.debug
- dotnetCorePackages.dotnet_10.vmr.man
