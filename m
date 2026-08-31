From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnetCorePackages: add riscv64-linux support
Date: Mon, 31 Aug 2026 16:16:39 +0000
Message-ID: <557475.rc3896273668@nixpkgs.nixlore.dev>
In-Reply-To: <557475.patch.6f0e6ca47d44@nixpkgs.nixlore.dev>
References: <557475@nixpkgs.nixlore.dev> <557475.patch.6f0e6ca47d44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557475#discussion_r3896273668
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-runner/package.nix b/pkgs/by-name/gi/github-runner/package.nix
> @@ -375,6 +387,7 @@ buildDotnetModule (finalAttrs: {
>        "x86_64-linux"
>        "aarch64-linux"
>        "aarch64-darwin"
> +      "riscv64-linux"

Unfortunately, this isn't enough to make this work. There are a lot of components upstream that depend on the architecture. For example: https://github.com/actions/runner/blob/main/src/Misc/externals.sh
