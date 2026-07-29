From: "C0BECTb" <C0BECTb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/telemt: init module
Date: Wed, 29 Jul 2026 19:11:07 +0000
Message-ID: <504272.rc3677341807@nixpkgs.nixlore.dev>
In-Reply-To: <504272.rc3258385212@nixpkgs.nixlore.dev>
References: <504272@nixpkgs.nixlore.dev> <504272.rc3258385212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504272#discussion_r3677341807
X-GitHub-Login: C0BECTb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/telemt/package.nix b/pkgs/by-name/te/telemt/package.nix
> @@ -3,23 +3,34 @@
>    rustPlatform,
>    fetchFromGitHub,
>  }:
> -rustPlatform.buildRustPackage rec {
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "telemt";
> -  version = "3.3.28";

Could you please tell me if [this](https://github.com/NixOS/nixpkgs/actions/runs/25221562570/job/73954859300?pr=504272#step:3:26) is a reason not to accept the merge? If so, should I rewrite the history of this pull request to remove that commit?

```
Error: Commit 939a9c86e919385b569f66a28b7857daa466304f's message's subject ("Merge branch 'NixOS:master' into telemt-module") was detected as not meeting our guidelines because it does not contain a colon followed by a whitespace. There are likely other issues as well.
```
