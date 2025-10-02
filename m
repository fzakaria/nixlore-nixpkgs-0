From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beyond-all-reason: add desktop item
Date: Thu, 02 Oct 2025 23:16:43 +0000
Message-ID: <448043.rc2400372298@nixpkgs.nixlore.dev>
In-Reply-To: <448043.patch.f26d273cc204@nixpkgs.nixlore.dev>
References: <448043@nixpkgs.nixlore.dev> <448043.patch.f26d273cc204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448043#discussion_r2400372298
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beyond-all-reason/package.nix b/pkgs/by-name/be/beyond-all-reason/package.nix
> @@ -12,12 +12,24 @@ let
> [...]
>  in
>  appimageTools.wrapType2 {
>    inherit pname version src;
>  
>    extraPkgs = pkgs: [ openal ];
>  
> +  extraInstallCommands = ''
> +    ls -lisah ${appimageContents}

```suggestion
```
