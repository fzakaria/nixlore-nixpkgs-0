From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flacon: 12.0.0 -> 13.0.2
Date: Sun, 09 Aug 2026 12:51:09 +0000
Message-ID: <544038.rc3743846369@nixpkgs.nixlore.dev>
In-Reply-To: <544038.patch.0f715ab9c7af@nixpkgs.nixlore.dev>
References: <544038@nixpkgs.nixlore.dev> <544038.patch.0f715ab9c7af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544038#discussion_r3743846369
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flacon/package.nix b/pkgs/by-name/fl/flacon/package.nix
> @@ -17,53 +17,67 @@
> [...]
> +  version = "13.0.1";
>  
>    src = fetchFromGitHub {
>      owner = "flacon";
>      repo = "flacon";
> -    tag = "v${finalAttrs.version}";
> -    hash = "sha256-r9SdQg6JTMoGxO2xUtkkBe5F5cajnsndZEq20BjJGuU=";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
