From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffcut: init at 2.0
Date: Mon, 17 Aug 2026 17:06:24 +0000
Message-ID: <553568.rc3797422280@nixpkgs.nixlore.dev>
In-Reply-To: <553568.patch.a960a16ac049@nixpkgs.nixlore.dev>
References: <553568@nixpkgs.nixlore.dev> <553568.patch.a960a16ac049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553568#discussion_r3797422280
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ff/ffcut/package.nix b/pkgs/by-name/ff/ffcut/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +}:
> +
> +let
> +  perlDeps = with perlPackages; [
> +    TimeDate
> +    FileWhich
> +  ];
> +  whichPatch = ./which.patch;

```suggestion
```
There's not much a problem with using this directly.
