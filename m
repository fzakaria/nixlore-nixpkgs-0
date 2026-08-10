From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] domoticz: 2026.2-unstable-2026-07-09 -> 2026.3
Date: Mon, 10 Aug 2026 17:34:33 +0000
Message-ID: <548931.rc3751874850@nixpkgs.nixlore.dev>
In-Reply-To: <548931.patch.b4c4b65a75e6@nixpkgs.nixlore.dev>
References: <548931@nixpkgs.nixlore.dev> <548931.patch.b4c4b65a75e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548931#discussion_r3751874850
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/domoticz/package.nix b/pkgs/by-name/do/domoticz/package.nix
> @@ -19,17 +19,18 @@
> [...]
> +  version = "2026.3";
>  
>    src = fetchFromGitHub {
>      owner = "domoticz";
>      repo = "domoticz";
> -    rev = "7e12d1e5d7bf3f7d083ef31d5dd611d678f89d48"; # pinned due to removed dependency (see nixpkgs pr #539060)
> -    hash = "sha256-+6EIEsgGTaLEPzBa/R5EYAxnYB3+cj54LGDJwutTQGA=";
> +    tag = version;

```suggestion
    tag = finalAttrs.version;
```
