From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arcdps-log-manager: init at 1.15
Date: Fri, 06 Feb 2026 15:58:44 +0000
Message-ID: <486947.rc2774842194@nixpkgs.nixlore.dev>
In-Reply-To: <486947.patch.168064f4c821@nixpkgs.nixlore.dev>
References: <486947@nixpkgs.nixlore.dev> <486947.patch.168064f4c821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486947#discussion_r2774842194
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arcdps-log-manager/package.nix b/pkgs/by-name/ar/arcdps-log-manager/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  meta = {
> +    description = "Manager for Guild Wars 2 log files.";
> +    longDescription = ''
> +      Manager for all your recorded logs. Filter logs, upload them with one click, find interesting statistics.
> +    '';
> +    homepage = "https://gw2scratch.com/tools/manager";
> +    changelog = "https://github.com/gw2scratch/evtc/releases";

```suggestion
    changelog = "https://github.com/gw2scratch/evtc/releases/tag/${finalAttrs.src.tag}";
```
AFAIK linking to the tag directly is more common
