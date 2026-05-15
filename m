From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anonymousoverflow: init at 1.14.1
Date: Fri, 15 May 2026 15:51:46 +0000
Message-ID: <520004.rc3249366883@nixpkgs.nixlore.dev>
In-Reply-To: <520004.patch.6beef34f4e76@nixpkgs.nixlore.dev>
References: <520004@nixpkgs.nixlore.dev> <520004.patch.6beef34f4e76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520004#discussion_r3249366883
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anonymousoverflow/package.nix b/pkgs/by-name/an/anonymousoverflow/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  pname = "anonymousoverflow";
> +  version = "1.13.0";
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "httpjamesm";
> +    repo = "AnonymousOverflow";
> +    tag = "v1.13.0";

```suggestion
    tag = "v${finalAttrs.version}";
```
Only `finalAttrs.pname` should be hardcoded, not `finalAttrs.version`
