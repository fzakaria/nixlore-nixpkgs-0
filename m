From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] better-adb-sync: init at 1.4.0
Date: Thu, 15 Jan 2026 23:23:55 +0000
Message-ID: <478934.rc2696317554@nixpkgs.nixlore.dev>
In-Reply-To: <478934.patch.660fab09e5e5@nixpkgs.nixlore.dev>
References: <478934@nixpkgs.nixlore.dev> <478934.patch.660fab09e5e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478934#discussion_r2696317554
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/better-adb-sync/package.nix b/pkgs/by-name/be/better-adb-sync/package.nix
> @@ -0,0 +1,41 @@
> +{
> +  lib,
> +  python3Packages,
> +  fetchFromGitHub,
> +  android-tools,
> +}:
> +
> +python3Packages.buildPythonApplication rec {

```suggestion
python3Packages.buildPythonApplication (finalAttrs: {
```
