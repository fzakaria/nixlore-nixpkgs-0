From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anonymousoverflow: init at 1.14.1
Date: Fri, 15 May 2026 15:52:08 +0000
Message-ID: <520004.rc3249368819@nixpkgs.nixlore.dev>
In-Reply-To: <520004.patch.6beef34f4e76@nixpkgs.nixlore.dev>
References: <520004@nixpkgs.nixlore.dev> <520004.patch.6beef34f4e76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520004#discussion_r3249368819
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anonymousoverflow/package.nix b/pkgs/by-name/an/anonymousoverflow/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  meta = {
> +    description = "Privacy-friendly alternative frontend for Stack Overflow";
> +    longDescription = ''
> +      AnonymousOverflow is a lightweight server-side rendered frontend for
> +      Stack Overflow threads that proxies requests through the instance.
> +    '';
> +    homepage = "https://github.com/httpjamesm/AnonymousOverflow";
> +    changelog = "https://github.com/httpjamesm/AnonymousOverflow/releases/tag/v1.13.0";

```suggestion
    changelog = "https://github.com/httpjamesm/AnonymousOverflow/releases/tag/${finalAttrs.src.tag}";
```
