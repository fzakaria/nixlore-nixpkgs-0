From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rux: init at 0.3.0
Date: Mon, 06 Jul 2026 11:01:49 +0000
Message-ID: <538690.rc3528321768@nixpkgs.nixlore.dev>
In-Reply-To: <538690@nixpkgs.nixlore.dev>
References: <538690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538690#discussion_r3528321768
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2843,6 +2841,8 @@ with pkgs;
>  
>    quota = if stdenv.hostPlatform.isLinux then linuxquota else unixtools.quota;
>  
> +  rux = callPackage ../development/compilers/rux { };
> +

```suggestion
```
