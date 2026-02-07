From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hyprvoice: init at version 0.1.13
Date: Sat, 07 Feb 2026 13:12:05 +0000
Message-ID: <480836.rc2777530981@nixpkgs.nixlore.dev>
In-Reply-To: <480836.patch.1e0453678f53@nixpkgs.nixlore.dev>
References: <480836@nixpkgs.nixlore.dev> <480836.patch.1e0453678f53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480836#discussion_r2777530981
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprvoice/package.nix b/pkgs/by-name/hy/hyprvoice/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  makeWrapper,
> +  pipewire,
> +  wl-clipboard,
> +  wtype,
> +  ydotool,
> +  libnotify,
> +}:
> +buildGoModule rec {

```suggestion
buildGoModule (finalAttrs: {
```
