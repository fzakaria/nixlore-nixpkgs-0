From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/podman: Error: netavark: iptables: No such file or directory (os error 2)
Date: Thu, 25 Sep 2025 08:01:48 +0000
Message-ID: <443714.c3332700514@nixpkgs.nixlore.dev>
In-Reply-To: <443714@nixpkgs.nixlore.dev>
References: <443714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443714#issuecomment-3332700514
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> yes, you can add as a package as the nix shell example, also from the [docs](https://search.nixos.org/packages?channel=25.05&show=podman&query=podman) you can add this to your `configuration.nix`:
> 
> ```
> environment.systemPackages = [
>     pkgs.podman
>   ];
> ```

Those are not the docs and the examples there are fully auto generated. They are not true for many many packages.
