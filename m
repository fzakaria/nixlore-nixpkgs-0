From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cortex-code: init at 0.26.0324
Date: Sun, 15 Mar 2026 20:33:20 +0000
Message-ID: <492345.rc2937312956@nixpkgs.nixlore.dev>
In-Reply-To: <492345.patch.9541f75d4b58@nixpkgs.nixlore.dev>
References: <492345@nixpkgs.nixlore.dev> <492345.patch.9541f75d4b58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492345#discussion_r2937312956
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cortex-code/package.nix b/pkgs/by-name/co/cortex-code/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +  autoPatchelfHook,
> +  makeWrapper,
> +  icu,
> +}:
> +
> +let
> +  version = "1.0.34+165650.2dc581466117";
> +  encodedVersion = builtins.replaceStrings [ "+" ] [ "%2B" ] version;

```suggestion
  encodedVersion = lib.replaceString "+" "%2B" version;
```
