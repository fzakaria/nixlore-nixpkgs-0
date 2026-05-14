From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anonymousoverflow: init at 1.14.1
Date: Thu, 14 May 2026 14:50:37 +0000
Message-ID: <520004.rc3242179910@nixpkgs.nixlore.dev>
In-Reply-To: <520004.patch.6beef34f4e76@nixpkgs.nixlore.dev>
References: <520004@nixpkgs.nixlore.dev> <520004.patch.6beef34f4e76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520004#discussion_r3242179910
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anonymousoverflow/package.nix b/pkgs/by-name/an/anonymousoverflow/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  meta = {
> +    description = "Privacy-friendly alternative frontend for Stack Overflow";
> +    longDescription = ''
> +      AnonymousOverflow is a lightweight server-side rendered frontend for
> +      Stack Overflow threads that proxies requests through the instance.
> +    '';
> +    homepage = "https://github.com/httpjamesm/${finalAttrs.repo}";
> +    changelog = "https://github.com/httpjamesm/${finalAttrs.repo}/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/httpjamesm/anonymousoverflow/releases/tag/${finalAttrs.src.tag}";
```
