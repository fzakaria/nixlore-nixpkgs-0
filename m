From: "lukaswrz" <lukaswrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dnscache: Introduce "package" option
Date: Fri, 02 Oct 2026 21:31:50 +0000
Message-ID: <568782.r5397049459@nixpkgs.nixlore.dev>
In-Reply-To: <568782@nixpkgs.nixlore.dev>
References: <568782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568782#pullrequestreview-5397049459
X-GitHub-Login: lukaswrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about the other references to `pkgs.djbdns`, shouldn't they be updated as well?

```
$ rg pkgs.djbdns nixos/modules/services/networking/dnscache.nix
31:      cp ${pkgs.djbdns}/etc/dnsroots.global $out/servers/@;
118:        "${lib.getExe' pkgs.djbdns "dnscache-conf"} dnscache dnscache /var/lib/dnscache ${config.services.dnscache.ip}"
```
