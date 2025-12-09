From: "aMOPel" <aMOPel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] fetchDenoDeps: init
Date: Tue, 09 Dec 2025 21:27:19 +0000
Message-ID: <453904.c3634350032@nixpkgs.nixlore.dev>
In-Reply-To: <453904@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904#issuecomment-3634350032
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would highly recommend that any functions you create that have the structure of:
> 
> ```nix
> {
>   some,
>   args,
> }:
>  stdenv{NoCC}.mkDerivation
> ```
> 
> instead uses `lib.extendMkDerivation` so that they do not need to be changed to it later, and support fixed-point arguments in their initial versions.

@RossSmyth please check, if I did a good job with this.
