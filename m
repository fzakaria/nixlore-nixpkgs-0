From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/brave: system-wide brave module/options
Date: Sun, 24 May 2026 20:06:43 +0000
Message-ID: <469315.rc3295232631@nixpkgs.nixlore.dev>
In-Reply-To: <469315.patch.6ef4af902bf6@nixpkgs.nixlore.dev>
References: <469315@nixpkgs.nixlore.dev> <469315.patch.6ef4af902bf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469315#discussion_r3295232631
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/brave.nix b/nixos/modules/programs/brave.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +    policies = lib.mkOption {
> +      type = lib.types.attrs;
> +      default = { };
> +      description = ''
> +        Additional Brave Enterprise policy settings.
> +        These follow the same format as Chromium policies:
> +        https://support.brave.app/hc/en-us/articles/360039248271-Group-Policy

```suggestion
        <https://support.brave.app/hc/en-us/articles/360039248271-Group-Policy>
```
