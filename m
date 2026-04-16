From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bulwark: init at 1.9.0, nixos/bulwark: init, nixos/tests/bulwark: add bulwark test
Date: Thu, 16 Apr 2026 22:54:17 +0000
Message-ID: <504200.rc3096842667@nixpkgs.nixlore.dev>
In-Reply-To: <504200.patch.93db3aca12af@nixpkgs.nixlore.dev>
References: <504200@nixpkgs.nixlore.dev> <504200.patch.93db3aca12af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504200#discussion_r3096842667
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/bulwark.nix b/nixos/modules/services/web-apps/bulwark.nix
> @@ -0,0 +1,377 @@
> [...]
> +        default = "branding/Bulwark_Logo_White.svg";
> +        description = "Custom logos for the sidebar (shown in the main app after login). Supported formats: SVG (recommended), PNG, WebP. Recommended size: min 24×24px, max 128×128px. Can be absolute URLs or paths relative to the `public/` directory. If not set, no logo is shown in the sidebar.";
> +      };
> +      login = {
> +        logo_light_url = mkOption {
> +          type = str;
> +          default = "branding/Bulwark_Logo_Color.svg";
> +          description = "Logos shown on the login page. Supported formats: SVG (recommended), PNG, WebP. Recommended size: min 32×32px, max 512×512px. Can be absolute URLs or paths relative to the `public/` directory. Light mode logo (shown on light backgrounds).";

```suggestion
          description = ''
            Logos shown on the login page.
            Supported formats: SVG (recommended), PNG, WebP.
            Recommended size: min 32×32px, max 512×512px.
            Can be absolute URLs or paths relative to the `public/` directory.
            Light mode logo (shown on light backgrounds).
          '';
```
Please split those long descriptions over multiple lines.
