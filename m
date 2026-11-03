From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openasar: fix (patch) for readonly modules dir
Date: Tue, 03 Nov 2026 20:14:32 +0000
Message-ID: <582751.rc4459933503@nixpkgs.nixlore.dev>
In-Reply-To: <582751.patch.da85bfbda0cf@nixpkgs.nixlore.dev>
References: <582751@nixpkgs.nixlore.dev> <582751.patch.da85bfbda0cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582751#discussion_r4459933503
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openasar/package.nix b/pkgs/by-name/op/openasar/package.nix
> @@ -23,6 +23,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      hash = "sha256-aKyhFsecE1nRYYQVSYPUm5MY69dfEv2MnmiyVxfrwhk=";
>    };
>  
> +  patches = [
> +    ./readonly-modules-dir.patch

```suggestion
    # Remove when upstream fix gets merged: https://github.com/GooseMod/OpenAsar/pull/262
    ./readonly-modules-dir.patch
```
