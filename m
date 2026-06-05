From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: 0.0.24 -> 0.0.25
Date: Fri, 05 Jun 2026 18:30:46 +0000
Message-ID: <528484.rc3364624910@nixpkgs.nixlore.dev>
In-Reply-To: <528484.patch.21c91b2da5fb@nixpkgs.nixlore.dev>
References: <528484@nixpkgs.nixlore.dev> <528484.patch.21c91b2da5fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528484#discussion_r3364624910
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
> @@ -42,6 +44,7 @@ stdenv.mkDerivation (
>    let
>      appName = "T3 Code (Alpha)";
>      electron = electron_40;
> +    pnpm = pnpm_10;

```suggestion
    pnpm = pnpm_10;
    pnpmWorkspaceList = [
      "@t3tools/monorepo"
      "t3..."
      "@t3tools/desktop..."
      "@t3tools/scripts..."
    ];
```
