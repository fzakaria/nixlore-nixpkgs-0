From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode{,-desktop}: 1.18.4 -> 1.18.9
Date: Wed, 29 Jul 2026 07:38:31 +0000
Message-ID: <546440.rc3672011422@nixpkgs.nixlore.dev>
In-Reply-To: <546440.patch.fc6181cbaaf8@nixpkgs.nixlore.dev>
References: <546440@nixpkgs.nixlore.dev> <546440.patch.fc6181cbaaf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546440#discussion_r3672011422
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -78,7 +79,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      # NOTE: Required else we get errors that our fixed-output derivation references store paths
>      dontFixup = true;
>  
> -    outputHash = "sha256-jMZSDlqNObSmWJZ0Xn0IwfYC2+mBbRYorfgD5Y2sHWs=";
> +    outputHash = "sha256-Xjn8vYfF/dNOPg1es9Ob6p04Blbl9111WwBatAOChlg=";

```suggestion
    outputHash = "sha256-cXA4umq5rPApiQdpFGB8jGmFB+e1+WkoFZUXKak1za0=";
```
