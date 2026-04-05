From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bloodhound-ce: 8.3.1 -> 8.4.1
Date: Sun, 05 Apr 2026 04:19:15 +0000
Message-ID: <468937.rc3036383210@nixpkgs.nixlore.dev>
In-Reply-To: <468937.patch.667c210b4b2c@nixpkgs.nixlore.dev>
References: <468937@nixpkgs.nixlore.dev> <468937.patch.667c210b4b2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468937#discussion_r3036383210
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bloodhound-ce/package.nix b/pkgs/by-name/bl/bloodhound-ce/package.nix
> @@ -55,7 +56,7 @@ let
>  
>      offlineCache = yarn-berry.fetchYarnBerryDeps {
>        inherit (finalAttrs) src patches missingHashes;
> -      hash = "sha256-0OXOZ9QVpOxqE4r1Gj0dOlEijY+JAqOvanntp5D5t1M=";
> +      hash = "sha256-NNu0YwtjTmEpJu3ps/hVgQ2L9iHIxR9afkZ5s2Wv/bk=";
>      };

```suggestion
    offlineCache = yarn-berry.fetchYarnBerryDeps {
      inherit (finalAttrs) src missingHashes;
      hash = "sha256-9BWTiMfoHjKAbW7OzP931UMWhRJg3Z+9YALeK1gPmZ8=";
    };
```
