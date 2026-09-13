From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnetCorePackages: add riscv64-linux support
Date: Sun, 13 Sep 2026 03:32:50 +0000
Message-ID: <557475.rc3998594141@nixpkgs.nixlore.dev>
In-Reply-To: <557475.rc3896273668@nixpkgs.nixlore.dev>
References: <557475@nixpkgs.nixlore.dev> <557475.rc3896273668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557475#discussion_r3998594141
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

I've started contributing the missing architecture handling upstream in https://github.com/actions/runner/pull/4710.
