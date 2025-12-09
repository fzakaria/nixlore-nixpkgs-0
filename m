From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] marksman: 2024-12-18 -> 2025-11-30
Date: Tue, 09 Dec 2025 09:09:25 +0000
Message-ID: <465158.rc2601725255@nixpkgs.nixlore.dev>
In-Reply-To: <465158.patch.d0028abcb760@nixpkgs.nixlore.dev>
References: <465158@nixpkgs.nixlore.dev> <465158.patch.d0028abcb760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465158#discussion_r2601725255
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/marksman/package.nix b/pkgs/by-name/ma/marksman/package.nix
> @@ -3,23 +3,26 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "artempyanykh";
>      repo = "marksman";
> -    rev = version;
> -    sha256 = "sha256-2OisUZHmf7k8vLkBGJG1HXNxaXmRF64x//bDK57S9to=";
> +    rev = finalAttrs.version;
> +    sha256 = "sha256-rEGMh4QsxTe35psbflYGgjjDDf0TzvItkx/ARE8ZC1E=";

Nit since there are already some refactoring changes in this PR:
```suggestion
    tag = finalAttrs.version;
    hash = "sha256-rEGMh4QsxTe35psbflYGgjjDDf0TzvItkx/ARE8ZC1E=";
```
