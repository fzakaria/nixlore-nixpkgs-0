From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feishin: 0.12.6 -> 0.20.1
Date: Thu, 25 Sep 2025 13:13:25 +0000
Message-ID: <445926.rc2379044933@nixpkgs.nixlore.dev>
In-Reply-To: <445926.patch.8c4c81665c1b@nixpkgs.nixlore.dev>
References: <445926@nixpkgs.nixlore.dev> <445926.patch.8c4c81665c1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445926#discussion_r2379044933
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/feishin/package.nix b/pkgs/by-name/fe/feishin/package.nix
> @@ -4,19 +4,21 @@
> [...]
>      repo = "feishin";
> -    rev = "v${version}";
> -    hash = "sha256-cnlPks/sJdcxHdIppHn8Q8d2tkwVlPMofQxjdAlBreg=";
> +    tag = "v${version}";
> +    hash = "sha256-WJMaLMrv6LSw/wxn7EZOSYqwAlgW3UkeYvxV4vEkCfM=";
>    };
>  
>    electron = electron_36;

```suggestion
  electron = electron_36;
  pnpm = pnpm_10;
```
