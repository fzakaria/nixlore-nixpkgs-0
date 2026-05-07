From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefoxpwa-unwrapped: 2.18.0 -> 2.18.2; nixos/tests/firefoxpwa: ensure Jellyfin readiness and increase disk size
Date: Thu, 07 May 2026 00:33:17 +0000
Message-ID: <510973.rc3198303766@nixpkgs.nixlore.dev>
In-Reply-To: <510973.patch.b5b050d1274e@nixpkgs.nixlore.dev>
References: <510973@nixpkgs.nixlore.dev> <510973.patch.b5b050d1274e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510973#discussion_r3198303766
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firefoxpwa-unwrapped/package.nix b/pkgs/by-name/fi/firefoxpwa-unwrapped/package.nix
> @@ -16,19 +16,19 @@
> [...]
>    pname = "firefoxpwa-unwrapped";
> -  version = "2.18.0";
> +  version = "2.18.2";
>  
>    src = fetchFromGitHub {
>      owner = "filips123";
>      repo = "PWAsForFirefox";
>      rev = "v${version}";

```suggestion
    tag = "v${version}";
```
