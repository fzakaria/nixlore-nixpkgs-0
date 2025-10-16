From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wyoming-openwakeword: 1.10.0 -> 2.0.0
Date: Thu, 16 Oct 2025 20:41:57 +0000
Message-ID: <452714.rc2437418774@nixpkgs.nixlore.dev>
In-Reply-To: <452714.patch.5f7f58ff8a3c@nixpkgs.nixlore.dev>
References: <452714@nixpkgs.nixlore.dev> <452714.patch.5f7f58ff8a3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452714#discussion_r2437418774
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wy/wyoming-openwakeword/package.nix b/pkgs/by-name/wy/wyoming-openwakeword/package.nix
> @@ -1,26 +1,29 @@
> [...]
>      owner = "rhasspy";
>      repo = "wyoming-openwakeword";
>      rev = "refs/tags/v${version}";
> -    hash = "sha256-5suYJ+Z6ofVAysoCdHi5b5K0JTYaqeFZ32Cm76wC5LU=";
> +    hash = "sha256-edSZ5W6oSPYLKuxjQerWRkAO/C+WeTiCosNnbS2sbh0=";
>    };
>  
> +  patches = [

```suggestion
  patches = [
    # Expose entrypoint as wyoming-openwakeword script
```
