From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] space-station-14-launcher: 0.33.0 -> 0.36.1
Date: Fri, 02 Jan 2026 03:25:49 +0000
Message-ID: <452639.rc2656779250@nixpkgs.nixlore.dev>
In-Reply-To: <452639.patch.038df396235d@nixpkgs.nixlore.dev>
References: <452639@nixpkgs.nixlore.dev> <452639.patch.038df396235d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452639#discussion_r2656779250
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/space-station-14-launcher/package.nix b/pkgs/by-name/sp/space-station-14-launcher/package.nix
> @@ -49,8 +51,8 @@ buildDotnetModule rec {
>    src = fetchFromGitHub {
>      owner = "space-wizards";
>      repo = "SS14.Launcher";
> -    tag = "v${version}";
> -    hash = "sha256-mEockP4fcNFP0h1j30cV2Czq751xjjpdaqQ0Wxe0+7M=";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
