From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.livekit-api: 1.0.12 -> 1.0.6
Date: Tue, 30 Sep 2025 12:45:20 +0000
Message-ID: <440580.rc2391294056@nixpkgs.nixlore.dev>
In-Reply-To: <440580.patch.89b359000209@nixpkgs.nixlore.dev>
References: <440580@nixpkgs.nixlore.dev> <440580.patch.89b359000209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440580#discussion_r2391294056
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/livekit-api/default.nix b/pkgs/development/python-modules/livekit-api/default.nix
> @@ -13,14 +13,14 @@
> [...]
> -  version = "1.0.12";
> +  version = "1.0.6";
>    pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "livekit";
>      repo = "python-sdks";
>      tag = "rtc-v${version}";

```suggestion
    tag = "api-v${version}";
```
