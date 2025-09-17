From: "augustomelo" <augustomelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/podman: Error: netavark: iptables: No such file or directory (os error 2)
Date: Wed, 17 Sep 2025 15:18:35 +0000
Message-ID: <443714.c3303495982@nixpkgs.nixlore.dev>
In-Reply-To: <443714@nixpkgs.nixlore.dev>
References: <443714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443714#issuecomment-3303495982
X-GitHub-Login: augustomelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes, you can add as a package as the nix shell example, also from the [docs](https://search.nixos.org/packages?channel=25.05&show=podman&query=podman) you can add this to your `configuration.nix`:

```
environment.systemPackages = [
    pkgs.podman
  ];
```
