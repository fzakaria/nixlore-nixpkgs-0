From: "iynaix" <iynaix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xwayland-satellite: 0.8.2 -> 0.8.3
Date: Thu, 24 Sep 2026 08:54:43 +0000
Message-ID: <566386.c5811010626@nixpkgs.nixlore.dev>
In-Reply-To: <566386@nixpkgs.nixlore.dev>
References: <566386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566386#issuecomment-5811010626
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> huh, or maybe not. I got a hash mismatch:
> 
> ```
> error: hash mismatch in fixed-output derivation '/nix/store/qk35a4b05rhrw4jn9bfvfxs97h7qihy4-source.drv':
>            specified: sha256-DZmJp4UM+DjxxgyEukhkBka47c998GifZsWRhElVKzY=
>               got:    sha256-eFEjCCniMCKeWU0PcZNv+tDYe08SLFPjRplyPY8OFt4=
>   error: Cannot build '/nix/store/b22hln69g9xlrd6qx4sh8kba7rdd302c-xwayland-satellite-0.8.3-vendor-staging.drv'.
>          Reason: 1 dependency failed.
>          Output paths:
>            /nix/store/d7zvdn53g12r08nw0hrkrym7qm6hlfj0-xwayland-satellite-0.8.3-vendor-staging
> ```
> 
> why is it fine for you guys but fails for me? Especially with the hash mismatch, that looks odd

They forced pushed in https://github.com/Supreeeme/xwayland-satellite/compare/a8b8c94a7766a9aaf65dfd8cf8ede7fc890383ca...b83eab900644e4c7c77982ce3d44cb490f0c5e1d :sweat:
