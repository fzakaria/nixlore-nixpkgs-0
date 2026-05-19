From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klaro: init at 1.0.1
Date: Tue, 19 May 2026 07:38:08 +0000
Message-ID: <478391.rc3264494086@nixpkgs.nixlore.dev>
In-Reply-To: <478391.patch.8547f6113cb4@nixpkgs.nixlore.dev>
References: <478391@nixpkgs.nixlore.dev> <478391.patch.8547f6113cb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478391#discussion_r3264494086
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kl/klaro/package.nix b/pkgs/by-name/kl/klaro/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +  meta = {
> +    description = "Simple and fast translation app for KDE Plasma";
> +    longDescription = ''
> +      A simple and fast translation app for KDE Plasma that helps you translate text between different languages.
> +    '';
> +    homepage = "https://github.com/DenysMb/Klaro";
> +    changelog = "https://github.com/DenysMb/Klaro/releases/tag/${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/DenysMb/Klaro/releases/tag/${finalAttrs.src.tag}";
```
