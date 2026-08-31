From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnetCorePackages: add riscv64-linux support
Date: Mon, 31 Aug 2026 16:44:58 +0000
Message-ID: <557475.rc3896477888@nixpkgs.nixlore.dev>
In-Reply-To: <557475.rc3896273668@nixpkgs.nixlore.dev>
References: <557475@nixpkgs.nixlore.dev> <557475.rc3896273668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557475#discussion_r3896477888
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-runner/package.nix b/pkgs/by-name/gi/github-runner/package.nix
> @@ -375,6 +387,7 @@ buildDotnetModule (finalAttrs: {
>        "x86_64-linux"
>        "aarch64-linux"
>        "aarch64-darwin"
> +      "riscv64-linux"

Hi,

Could we work together to add this support upstream ?
Also nixpkgs package doesn't use externals.sh it symlinks own nodejs into externals/, and a runner built from this PR is already operational on riscv64 hardware, serving jobs including JavaScript actions.
https://github.com/liberodark/nixpkgs/blob/2f5c7bd5a67a113c86ed5ba1d846a18682a7a970/pkgs/by-name/gi/github-runner/package.nix#L255-L299

Best Regards
