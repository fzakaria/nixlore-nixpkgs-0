From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hid-fanatecff: Init at 0.2.2
Date: Mon, 18 Aug 2025 01:50:00 +0000
Message-ID: <434560.rc2281135768@nixpkgs.nixlore.dev>
In-Reply-To: <434560.patch.0faf4787f665@nixpkgs.nixlore.dev>
References: <434560@nixpkgs.nixlore.dev> <434560.patch.0faf4787f665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434560#discussion_r2281135768
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/hid-fanatecff/default.nix b/pkgs/os-specific/linux/hid-fanatecff/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  fetchFromGitHub,
> +  kernel,
> +  linuxConsoleTools,
> +  nix-update-script,
> +}:
> +
> +let
> +  moduledir = "lib/modules/${kernel.modDirVersion}/kernel/drivers/hid";

```suggestion
  moduleDir = "lib/modules/${kernel.modDirVersion}/kernel/drivers/hid";
```
