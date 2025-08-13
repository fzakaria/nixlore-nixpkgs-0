From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collectl: init at 4.3.20.1
Date: Wed, 13 Aug 2025 12:00:03 +0000
Message-ID: <433364.rc2273183355@nixpkgs.nixlore.dev>
In-Reply-To: <433364@nixpkgs.nixlore.dev>
References: <433364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433364#discussion_r2273183355
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/collectl/linux.nix b/pkgs/by-name/co/collectl/linux.nix
> @@ -0,0 +1,127 @@
> [...]
> +    version
> +    meta
> +    passthru
> +    ;
> +
> +  src = fetchurl {
> +    url = "https://sourceforge.net/projects/collectl/files/collectl-${version}.src.tar.gz/download";
> +    name = "collectl-${version}.src.tar.gz";

```suggestion
```
Why are we renaming the source?
