From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] removeBinaryBlobsHook: init
Date: Thu, 03 Dec 2026 22:48:59 +0000
Message-ID: <596565.rc4792652800@nixpkgs.nixlore.dev>
In-Reply-To: <596565.rc4792182145@nixpkgs.nixlore.dev>
References: <596565@nixpkgs.nixlore.dev> <596565.rc4792182145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596565#discussion_r4792652800
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203224859._WJTDWeT6tgY6QapDX_0dh1BxebfuhWYnzsfgtyE1fM@z>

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

Done. That name change is an stdenv rebuild, making this kind of painful to bikeshed, but i do like this better. I love having remote builders at the hackspace to push these stupid rebuilds to :P
