From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] lomiri.*: Fix CMake 4 compat
Date: Tue, 14 Oct 2025 19:23:43 +0000
Message-ID: <450821.rc2430197607@nixpkgs.nixlore.dev>
In-Reply-To: <450821.patch.d061af0b7e87@nixpkgs.nixlore.dev>
References: <450821@nixpkgs.nixlore.dev> <450821.patch.d061af0b7e87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450821#discussion_r2430197607
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/qml/lomiri-push-qml/default.nix b/pkgs/desktops/lomiri/qml/lomiri-push-qml/default.nix
> @@ -13,24 +13,15 @@
> [...]
> +  version = "0.3.1";
>  
>    src = fetchFromGitLab {
>      owner = "ubports";
>      repo = "development/core/lomiri-push-qml";
> -    rev = "6f87ee5cf92e2af0e0ce672835e71704e236b8c0";
> -    hash = "sha256-ezLcQRJ7Sq/TVbeGJL3Vq2lzBe7StRRCrWXZs2CCUX8=";
> +    rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```
