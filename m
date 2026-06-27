From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysboard: init at 9.9.9-unstable-2025-10-23
Date: Sat, 27 Jun 2026 05:51:50 +0000
Message-ID: <505159.rc3485376663@nixpkgs.nixlore.dev>
In-Reply-To: <505159.patch.6c44d79140d7@nixpkgs.nixlore.dev>
References: <505159@nixpkgs.nixlore.dev> <505159.patch.6c44d79140d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505159#discussion_r3485376663
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sysboard/package.nix b/pkgs/by-name/sy/sysboard/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    owner = "System64fumo";
> +    repo = "sysboard";
> +    rev = "1a032fb4dd76f3f5496955d293eab2ea90f7fc15";
> +    hash = "sha256-wSx1YyzZvcuCscSSQi+nrvvIh0iFjLDQgnBXN80KfFU=";
> +  };
> +
> +  # tries to use absolute paths, use relative instead
> +  # this is referenced from pkg source of syshud

```suggestion
```
That's pretty standard to do and we do not need to mention it in a comment
