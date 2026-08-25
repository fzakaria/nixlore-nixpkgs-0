From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pufferpanel + pufferpanel: 2.6.9 -> 3.0.6
Date: Tue, 25 Aug 2026 23:43:08 +0000
Message-ID: <505351.rc3858457626@nixpkgs.nixlore.dev>
In-Reply-To: <505351.patch.73c0994f18bd@nixpkgs.nixlore.dev>
References: <505351@nixpkgs.nixlore.dev> <505351.patch.73c0994f18bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505351#discussion_r3858457626
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pufferpanel.nix b/nixos/tests/pufferpanel.nix
> @@ -9,31 +9,35 @@
> [...]
> +        extraPackages = [
> +          pkgs.netcat
> +          pkgs.bash
> +        ];
>          environment = {
>            PUFFER_PANEL_REGISTRATIONENABLED = "false";
>            PUFFER_PANEL_SETTINGS_COMPANYNAME = "NixOS";
> +          PUFFER_SECURITY_DISABLEUNSHARE = "true";

```suggestion
          PUFFER_SECURITY_DISABLEUNSHARE = "true"; # does not work with our hardening
```
