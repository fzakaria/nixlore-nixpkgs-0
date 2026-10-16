From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] microkit: init at 2.3.1
Date: Fri, 16 Oct 2026 14:59:36 +0000
Message-ID: <559590.rc4296037125@nixpkgs.nixlore.dev>
In-Reply-To: <559590.patch.cc623d4702e7@nixpkgs.nixlore.dev>
References: <559590@nixpkgs.nixlore.dev> <559590.patch.cc623d4702e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559590#discussion_r4296037125
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microkit/package.nix b/pkgs/by-name/mi/microkit/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +      for every supported board and build configuration.
> +
> +      Build systems locate the rest of the SDK through the MICROKIT_SDK
> +      environment variable, which should point at this package's root.
> +    '';
> +    homepage = "https://docs.sel4.systems/projects/microkit/";
> +    changelog = "https://github.com/seL4/microkit/releases/tag/${finalAttrs.version}";
> +    license = lib.licenses.bsd2;

I'm not confident this is all, i.e. this contains binary distribution of seL4 which is GPL, IIRC.
