From: "tbaldwin-dev" <tbaldwin-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ilspycmd: 9.1 -> 11.2
Date: Sat, 07 Nov 2026 15:51:48 +0000
Message-ID: <580697.rc4502577330@nixpkgs.nixlore.dev>
In-Reply-To: <580697.rc4502294598@nixpkgs.nixlore.dev>
References: <580697@nixpkgs.nixlore.dev> <580697.rc4502294598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580697#discussion_r4502577330
X-GitHub-Login: tbaldwin-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/il/ilspycmd/package.nix b/pkgs/by-name/il/ilspycmd/package.nix
> @@ -7,37 +7,71 @@
> [...]
> +  version = "11.2";
>  
>    src = fetchFromGitHub {
>      owner = "icsharpcode";
>      repo = "ILSpy";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-YkZEStCI6Omu8HgClm5qHnXxm5pKJVILtbydY8vAFic=";
> +    hash = "sha256-olflnm588sAYJODz0523SQjfVfhx+NWkJ2U3BcpfcvQ=";

I believe you are correct see https://github.com/NixOS/nixpkgs/issues/8567

Could we use https://github.com/NixOS/nixpkgs/pull/465497 to get the version instead?
