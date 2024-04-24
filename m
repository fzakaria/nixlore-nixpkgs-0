From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] swhkd: add package and module
Date: Wed, 24 Apr 2024 20:00:52 +0000
Message-ID: <306159.rc1578454083@nixpkgs.nixlore.dev>
In-Reply-To: <306159.rc1575947112@nixpkgs.nixlore.dev>
References: <306159@nixpkgs.nixlore.dev> <306159.rc1575947112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306159#discussion_r1578454083
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swhkd/package.nix b/pkgs/by-name/sw/swhkd/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +}:
> +rustPlatform.buildRustPackage rec {
> +    pname = "swhkd";
> +    version = "1.2.1-unstable-2024-04-06";
> +
> +    # split-output derivation, since there's a fair amount of associated data for
> +    # pkexec and such.
> +    outputs = [ "bin" "man" "out" ];

considering the previous PR got two approvals while not generating any of that data, it would seem not.
