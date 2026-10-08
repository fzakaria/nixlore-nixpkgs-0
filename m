From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whisp: init at 1.6.1
Date: Thu, 08 Oct 2026 19:54:25 +0000
Message-ID: <542081.rc4223504742@nixpkgs.nixlore.dev>
In-Reply-To: <542081.patch.72e309d088b4@nixpkgs.nixlore.dev>
References: <542081@nixpkgs.nixlore.dev> <542081.patch.72e309d088b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542081#discussion_r4223504742
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whisp/package.nix b/pkgs/by-name/wh/whisp/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +  meta = {
> +    description = "The Anti-Note for GNOME";
> +    longDescription = ''
> +      The Anti-Note for GNOME.
> +      A fluid, gesture-driven scratchpad designed for absolute speed.
> +    '';
> +    homepage = "https://tanaybhomia.github.io/Whisp/";

```suggestion
    homepage = "https://tanaybhomia.github.io/Whisp/";
    changelog = "https://github.com/tanaybhomia/Whisp/releases/tag/${finalAttrs.src.tag}";
```
