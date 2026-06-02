From: "kryzar" <kryzar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-calendar: Crash assertion 'tz != NULL' failed. System does not seem to provide a timezone to GLib
Date: Tue, 02 Jun 2026 00:22:30 +0000
Message-ID: <474452.c4597570405@nixpkgs.nixlore.dev>
In-Reply-To: <474452@nixpkgs.nixlore.dev>
References: <474452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474452#issuecomment-4597570405
X-GitHub-Login: kryzar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
~ ❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.33, NixOS, 26.11 (Zokor), 26.11.20260531.331800d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/3a2vdn5i7vd2wl654xs8nb52jf1v6cbh-source`
```

Pinging the maintainers: @jtojnar @bobby285271 @dasj19 @hedning

Please point us to a more relevant issue or package if necessary :)
