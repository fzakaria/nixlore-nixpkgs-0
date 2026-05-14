From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anonymousoverflow: init at 1.14.1
Date: Thu, 14 May 2026 14:49:14 +0000
Message-ID: <520004.rc3242171622@nixpkgs.nixlore.dev>
In-Reply-To: <520004.patch.6beef34f4e76@nixpkgs.nixlore.dev>
References: <520004@nixpkgs.nixlore.dev> <520004.patch.6beef34f4e76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520004#discussion_r3242171622
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anonymousoverflow/package.nix b/pkgs/by-name/an/anonymousoverflow/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  subPackages = [ "." ];
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  env.CGO_ENABLED = 0;
> +
> +  postInstall = ''
> +    install -d $out/share/${finalAttrs.pname}

```suggestion
    install -d $out/share/anonymousoverflow
```
All `finalAttrs.pname` should be changed to their hardcoded
