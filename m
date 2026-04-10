From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmtcp: unstable-2022-02-28 -> 4.1.0
Date: Fri, 10 Apr 2026 17:26:03 +0000
Message-ID: <490886.rc3065784976@nixpkgs.nixlore.dev>
In-Reply-To: <490886.patch.184dadc4058e@nixpkgs.nixlore.dev>
References: <490886@nixpkgs.nixlore.dev> <490886.patch.184dadc4058e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490886#discussion_r3065784976
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dmtcp/package.nix b/pkgs/by-name/dm/dmtcp/package.nix
> @@ -9,33 +9,39 @@
> [...]
>  
>    dontDisableStatic = true;
>  
> +  nativeCheckInputs = [
> +    perl
> +    python3
> +  ];
> +  HAS_PYTHON3 = "yes";

```suggestion
  env.HAS_PYTHON3 = "yes";
```
