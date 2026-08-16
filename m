From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ergochat: 2.17.0 -> 2.19.1
Date: Sun, 16 Aug 2026 07:14:58 +0000
Message-ID: <553229.rc3791211045@nixpkgs.nixlore.dev>
In-Reply-To: <553229.patch.9b37ccf1038b@nixpkgs.nixlore.dev>
References: <553229@nixpkgs.nixlore.dev> <553229.patch.9b37ccf1038b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553229#discussion_r3791211045
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/er/ergochat/package.nix b/pkgs/by-name/er/ergochat/package.nix
> @@ -3,19 +3,35 @@
> [...]
> +  version = "2.19.1";
>  
>    src = fetchFromGitHub {
>      owner = "ergochat";
>      repo = "ergo";
>      rev = "v${finalAttrs.version}";
> -    sha256 = "sha256-ajLecAgE74Et7XRGtpGoA9DAcSzBEtRzLm47nHn1Amo=";
> +    sha256 = "sha256-3td479xoo+ak1vqARzQKis2FrvokKuwRfLT4eW/6TK4=";

```suggestion
    sha256 = "sha256-yzGLOpECalSOv1zBpVkyDlHGaHSsQNsAoNa2jgLpsgM=";
```

I got a hash mismatch when building this.
