From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] removeBinaryBlobsHook: init
Date: Thu, 03 Dec 2026 22:04:26 +0000
Message-ID: <596565.rc4792182145@nixpkgs.nixlore.dev>
In-Reply-To: <596565.patch.a18d058b1715@nixpkgs.nixlore.dev>
References: <596565@nixpkgs.nixlore.dev> <596565.patch.a18d058b1715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596565#discussion_r4792182145
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203220426.RYgzxGTkpfbpwAG3s0S0HZQBLqn29YQamx-Wpi-hkj4@z>

> diff --git a/pkgs/by-name/re/removeBinaryBlobsHook/hook.sh b/pkgs/by-name/re/removeBinaryBlobsHook/hook.sh
> @@ -0,0 +1,29 @@
> [...]
> +
> +removeBinaryBlobsHook() {
> +    echo Executing removeBinaryBlobsHook
> +
> +    local -a excludeArgs=()
> +    local path
> +
> +    if [[ -n "${allowBinaryBlobsIn[*]-}" ]]; then

```suggestion
    if [[ -n "${allowBinaryBlobPaths[*]-}" ]]; then
```
