From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readest: 0.11.1 -> 0.11.4
Date: Thu, 11 Jun 2026 05:54:59 +0000
Message-ID: <529982.rc3393607098@nixpkgs.nixlore.dev>
In-Reply-To: <529982.patch.890c3e0ba087@nixpkgs.nixlore.dev>
References: <529982@nixpkgs.nixlore.dev> <529982.patch.890c3e0ba087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529982#discussion_r3393607098
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix
> @@ -44,13 +44,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    pnpmRoot = "../..";
>    pnpmDeps = fetchPnpmDeps {
>      inherit (finalAttrs) pname version src;
> -    pnpm = pnpm_10;
> +    pnpm = pnpm_11;
>      fetcherVersion = 3;
> -    hash = "sha256-AnCxGeYaA5pY3tXA8e03fAXvU/mj4mBP0ZA3MUkodNo=";
> +    hash = "sha256-K6KQfXKBopTFJ4LKbFYSe0wVtwWkkhj40nMzYosBeGw=";

I can't update/download the pnpmDeps hash because of:

```
[23] The operation was aborted due to timeout

TimeoutError: The operation was aborted due to timeout
    at new DOMException (node:internal/per_context/domexception:76:18)
    at Timeout._onTimeout (node:internal/abort_controller:154:9)
    at listOnTimeout (node:internal/timers:605:17)
    at process.processTimers (node:internal/timers:541:7)
```

This doesn't happen on GitHub, though, as it seems it can [reach up to the fixupPhase](https://github.com/eljamm/nixpkgs-review-gha/actions/runs/27326579240/job/80728962383#step:4:5927). But my internet is fine and I've never encountered this before ...
