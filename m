From: "Renna42" <Renna42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openscreen: init at 1.1.0
Date: Sat, 31 Jan 2026 06:24:20 +0000
Message-ID: <483633.c3827668095@nixpkgs.nixlore.dev>
In-Reply-To: <483633@nixpkgs.nixlore.dev>
References: <483633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483633#issuecomment-3827668095
X-GitHub-Login: Renna42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
>
> Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)
>
> Command: `nixpkgs-review pr 483633` Commit: [`5e27a9e20c4f90f6d62113ae57c7ece3d87aceb0`](https://github.com/NixOS/nixpkgs/commit/5e27a9e20c4f90f6d62113ae57c7ece3d87aceb0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5e27a9e20c4f90f6d62113ae57c7ece3d87aceb0..pull/483633/head)) Merge: [`12c76764b3c6bc49fb873e2163755d954408a033`](https://github.com/NixOS/nixpkgs/commit/12c76764b3c6bc49fb873e2163755d954408a033)
>
> Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/21537924368
> ### `x86_64-linux`
> ✅ 1 package built:
>
>
> ### `aarch64-linux`
> ❌ 1 package failed to build:
>
>
> Error logs: `aarch64-linux`
>
> ### `x86_64-darwin` (sandbox = relaxed)
> ✅ 1 package built:
>
>
> ### `aarch64-darwin` (sandbox = relaxed)
> ✅ 1 package built:

node-gyp <= 9 required Python <= 3.11. And nixpkgs provided Python 3.13 as default. So we have two way to fix it.

1. Just pin the Python version to 3.11
2. Patch package.json to use node-gyp >= 10

But I have no idea how to choose what method to do it.
