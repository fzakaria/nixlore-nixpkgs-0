From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micro: use finalAttrs, drop deprecated options
Date: Sat, 07 Nov 2026 07:55:09 +0000
Message-ID: <584305.rc4500750484@nixpkgs.nixlore.dev>
In-Reply-To: <584305.patch.3f3fd905853a@nixpkgs.nixlore.dev>
References: <584305@nixpkgs.nixlore.dev> <584305.patch.3f3fd905853a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584305#discussion_r4500750484
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/micro/package.nix b/pkgs/by-name/mi/micro/package.nix
> @@ -13,91 +12,90 @@
> [...]
>  
> -    src = fetchFromGitHub {
> -      owner = "micro-editor";
> -      repo = "micro";
> -      rev = "v${self.version}";
> -      hash = "sha256-4C6TtMU6PIYX7lO+o4GRVnIsKnYJxjAqPdoOyAwi7Gc=";
> -    };
> +(buildGoModule (finalAttrs: {

I think this parenthesis is redundant 
```suggestion
buildGoModule (finalAttrs: {
```
