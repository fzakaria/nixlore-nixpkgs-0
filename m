From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elfinfo: 1.2.2 -> 1.2.3
Date: Mon, 09 Nov 2026 20:44:05 +0000
Message-ID: <584873.rc4517758543@nixpkgs.nixlore.dev>
In-Reply-To: <584873.patch.3361834c2bd9@nixpkgs.nixlore.dev>
References: <584873@nixpkgs.nixlore.dev> <584873.patch.3361834c2bd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584873#discussion_r4517758543
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/elfinfo/package.nix b/pkgs/by-name/el/elfinfo/package.nix
> @@ -2,27 +2,31 @@
> [...]
> +  version = "1.2.3";
>  
>    src = fetchFromGitHub {
>      owner = "xyproto";
>      repo = "elfinfo";
> -    rev = finalAttrs.version;
> -    sha256 = "sha256-HnjHOjanStqmDXnc6Z9w0beCMJFf/ndWbYxoDEaOws4=";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
