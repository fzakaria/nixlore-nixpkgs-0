From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whisper: built with `-no-pie` (prebuilt libraries)
Date: Sat, 01 Nov 2025 07:05:29 +0000
Message-ID: <457358.rc2483167453@nixpkgs.nixlore.dev>
In-Reply-To: <457358.patch.4f59e2fa23e1@nixpkgs.nixlore.dev>
References: <457358@nixpkgs.nixlore.dev> <457358.patch.4f59e2fa23e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457358#discussion_r2483167453
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whisper/package.nix b/pkgs/by-name/wh/whisper/package.nix
> @@ -35,6 +35,12 @@ stdenv.mkDerivation rec {
>  
>    enableParallelBuilding = true;
>  
> +  # The package comes with [rebuilt static

```suggestion
  # The package comes with rebuilt static
```
