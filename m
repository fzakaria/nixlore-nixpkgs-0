From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mise: 2026.8.6 -> 2026.9.3
Date: Thu, 10 Sep 2026 20:11:43 +0000
Message-ID: <561305.rc3983074477@nixpkgs.nixlore.dev>
In-Reply-To: <561305.patch.52148269fa43@nixpkgs.nixlore.dev>
References: <561305@nixpkgs.nixlore.dev> <561305.patch.52148269fa43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561305#discussion_r3983074477
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mise/package.nix b/pkgs/by-name/mi/mise/package.nix
> @@ -59,13 +77,25 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>    '';
>  
>    nativeCheckInputs = [
>      cacert
>      cmake
> +    coreutils
>      # gix spawns git-upload-pack by name in file:// clone tests.
>      git

```suggestion
    gitMinimal
```
