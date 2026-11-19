From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maddy: 0.9.7 -> 0.9.8
Date: Thu, 19 Nov 2026 20:55:47 +0000
Message-ID: <590587.rc4635000488@nixpkgs.nixlore.dev>
In-Reply-To: <590587.patch.33b1f9158fb8@nixpkgs.nixlore.dev>
References: <590587@nixpkgs.nixlore.dev> <590587.patch.33b1f9158fb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590587#discussion_r4635000488
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maddy/package.nix b/pkgs/by-name/ma/maddy/package.nix
> @@ -12,16 +12,16 @@
> [...]
>    pname = "maddy";
> -  version = "0.9.7";
> +  version = "0.9.8";
>  
>    src = fetchFromGitHub {
>      owner = "foxcpp";
>      repo = "maddy";
>      rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
