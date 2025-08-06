From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feishin: 0.12.6 -> 0.20.0
Date: Wed, 06 Aug 2025 16:33:56 +0000
Message-ID: <428283.rc2257721881@nixpkgs.nixlore.dev>
In-Reply-To: <428283.patch.5a6811ccfe7b@nixpkgs.nixlore.dev>
References: <428283@nixpkgs.nixlore.dev> <428283.patch.5a6811ccfe7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428283#discussion_r2257721881
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/feishin/package.nix b/pkgs/by-name/fe/feishin/package.nix
> @@ -1,98 +1,80 @@
> [...]
> +  version = "0.19.0";
>  
>    src = fetchFromGitHub {
>      owner = "jeffvli";
>      repo = "feishin";
> -    rev = "v${version}";
> -    hash = "sha256-cnlPks/sJdcxHdIppHn8Q8d2tkwVlPMofQxjdAlBreg=";
> +    rev = "v0.19.0";

```suggestion
    rev = "v${finalAttrs.version}";
```
