From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cortex-code: init at 0.26.0324
Date: Thu, 26 Mar 2026 22:32:22 +0000
Message-ID: <492345.rc2998001526@nixpkgs.nixlore.dev>
In-Reply-To: <492345.patch.9541f75d4b58@nixpkgs.nixlore.dev>
References: <492345@nixpkgs.nixlore.dev> <492345.patch.9541f75d4b58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492345#discussion_r2998001526
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cortex-code/package.nix b/pkgs/by-name/co/cortex-code/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +  autoPatchelfHook,
> +  makeWrapper,
> +  icu,
> +}:
> +
> +let
> +  version = "1.0.39+183749.d046a8122126";
> +  encodedVersion = lib.replaceStrings [ "+" ] [ "%2B" ] version;

```suggestion
  encodedVersion = lib.replaceString "+" "%2B" version;
```
