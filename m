From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pelican-wings: 1.0.0-rc.1 -> 1.0.0-rc.2
Date: Thu, 12 Nov 2026 09:51:36 +0000
Message-ID: <587087.rc4548821035@nixpkgs.nixlore.dev>
In-Reply-To: <587087.patch.fba166e8c70e@nixpkgs.nixlore.dev>
References: <587087@nixpkgs.nixlore.dev> <587087.patch.fba166e8c70e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587087#discussion_r4548821035
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/pelican-wings/package.nix b/pkgs/by-name/pe/pelican-wings/package.nix
> @@ -48,6 +48,11 @@ buildGoModule (finalAttrs: {
>      };
>    };
>  
> +  # These checks have to be skiped as they are trying to set setuid, setgid, sticky, which is blocked by the nix sandbox

```suggestion
  # Skip checks that try to set setuid, setgid, sticky, which is blocked by the nix sandbox.
```
