From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: 4.91.1 -> 4.115.0
Date: Sat, 07 Mar 2026 21:50:18 +0000
Message-ID: <486785.rc2900640242@nixpkgs.nixlore.dev>
In-Reply-To: <486785.patch.ac72964e813c@nixpkgs.nixlore.dev>
References: <486785@nixpkgs.nixlore.dev> <486785.patch.ac72964e813c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486785#discussion_r2900640242
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code-server/package.nix b/pkgs/by-name/co/code-server/package.nix
> @@ -225,30 +237,26 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    ${patchEsbuild "./lib/vscode/build" "0.12.6"}
> -    ${patchEsbuild "./lib/vscode/extensions" "0.11.23"}
> -
> -    # Kerberos errors while building, so remove it for now as it is not
> -    # required.
> -    yarn remove kerberos --cwd lib/vscode/remote --offline --frozen-lockfile --ignore-scripts --ignore-engines
> +    ${patchEsbuild "./lib/vscode/build" "0.27.2" esbuild_0272}
> +    ${patchEsbuild "./lib/vscode/extensions" "0.27.2" esbuild_0272}

```suggestion
    ${patchEsbuild "./lib/vscode/build" "0.27.2"}
    ${patchEsbuild "./lib/vscode/extensions" "0.27.2"}
```
