From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pinnacle: init at 0.2.4
Date: Fri, 23 Jan 2026 21:48:22 +0000
Message-ID: <482695.rc2722958965@nixpkgs.nixlore.dev>
In-Reply-To: <482695.patch.0a601a67d729@nixpkgs.nixlore.dev>
References: <482695@nixpkgs.nixlore.dev> <482695.patch.0a601a67d729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482695#discussion_r2722958965
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/pinnacle.nix b/nixos/modules/programs/wayland/pinnacle.nix
> @@ -0,0 +1,63 @@
> [...]
> +    '';
> +  };
> +
> +  config = lib.mkIf cfg.enable (
> +    lib.mkMerge [
> +      {
> +        environment.systemPackages = [ cfg.package ];
> +        services.dbus.enable = true;

```suggestion
```
without dbus systemd is not working
