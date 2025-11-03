From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: cant add drive
Date: Mon, 03 Nov 2025 12:11:14 +0000
Message-ID: <458086.c3480214785@nixpkgs.nixlore.dev>
In-Reply-To: <458086@nixpkgs.nixlore.dev>
References: <458086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458086#issuecomment-3480214785
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kde, but extra portals are set:

```bash
nix-repl> :p nixosConfigurations.Yon.config.xdg.portal
{
  config = { };
  configPackages = [
    «derivation /nix/store/adsnbbk0ihxxf8s17dhfasxqvfn718gh-plasma-workspace-6.5.1.drv»
  ];
  enable = true;
  extraPortals = [
    «derivation /nix/store/clqskzngknhgdmq8fri4yjdh5bz6wp1n-kwallet-6.19.0.drv»
    «derivation /nix/store/6vjscnr2phm0mvifh6q4yj7zv4zk20aw-xdg-desktop-portal-kde-6.5.1.drv»
    «derivation /nix/store/02gby2p7pvikh4nbvari1xkzihxs99sg-xdg-desktop-portal-gtk-1.15.3.drv»
  ];
  gtkUsePortal = «error: The option `xdg.portal.gtkUsePortal' can no longer be used since it's been removed. This option has been removed due to being unsupported and discouraged by the GTK developers.
»;
  lxqt = {
    enable = false;
    styles = [ ];
  };
  wlr = {
    enable = false;
    settings = { };
  };
  xdgOpenUsePortal = false;
}

```
