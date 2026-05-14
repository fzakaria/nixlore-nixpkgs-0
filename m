From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gothub: init at 0-unstable-2026-10-14
Date: Thu, 14 May 2026 14:30:49 +0000
Message-ID: <520005.rc3242053065@nixpkgs.nixlore.dev>
In-Reply-To: <520005.patch.b7fa0283865b@nixpkgs.nixlore.dev>
References: <520005@nixpkgs.nixlore.dev> <520005.patch.b7fa0283865b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520005#discussion_r3242053065
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gothub/package.nix b/pkgs/by-name/go/gothub/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  meta = {
> +    description = "Alternative privacy-friendly frontend for GitHub";
> +    longDescription = ''
> +      GotHub is a lightweight, JavaScript-free frontend for GitHub that keeps
> +      requests to GitHub server-side.
> +    '';
> +    homepage = "https://codeberg.org/${finalAttrs.pname}/${finalAttrs.pname}";
> +    changelog = "https://codeberg.org/${finalAttrs.pname}/${finalAttrs.pname}/compare/a54bf8c21760edad18f2b07d40090df75382eccb...${finalAttrs.rev}";

```suggestion
    changelog = "https://codeberg.org/${finalAttrs.pname}/${finalAttrs.pname}/compare/a54bf8c21760edad18f2b07d40090df75382eccb...${finalAttrs.src.rev}";
```
Not a big fan of this way to do changelog, but I can't think of another way to do it
