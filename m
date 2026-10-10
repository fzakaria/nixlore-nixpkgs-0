From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-26.05] codechecker: 6.28.0 -> 6.28.3
Date: Sat, 10 Oct 2026 19:02:29 +0000
Message-ID: <572554.rc4238835643@nixpkgs.nixlore.dev>
In-Reply-To: <572554.patch.e94bdf7ebda3@nixpkgs.nixlore.dev>
References: <572554@nixpkgs.nixlore.dev> <572554.patch.e94bdf7ebda3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572554#discussion_r4238835643
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codechecker/package.nix b/pkgs/by-name/co/codechecker/package.nix
> @@ -45,6 +45,7 @@ python3Packages.buildPythonApplication rec {
>      pyyaml
>      requests
>      types-pyyaml
> +    types-setuptools
>      sarif-tools
>      types-psutil

Add `types-lxml` here
