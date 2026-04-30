From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exim: 4.99.1 -> 4.99.2
Date: Thu, 30 Apr 2026 16:55:26 +0000
Message-ID: <514915.r4206993891@nixpkgs.nixlore.dev>
In-Reply-To: <514915@nixpkgs.nixlore.dev>
References: <514915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514915#pullrequestreview-4206993891
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/1c3fe55ad329cbcb28471bb30f05c9827f724c76/pkgs#package-updates

Everything below built/tested on `x86_64-linux`, within NixOS 25.11, after cherry-picking [the commit](https://github.com/NixOS/nixpkgs/pull/514915/commits/b3a331ef7bbda09aeb61ea2d6c0652fce2e1134e) onto [current nixos-unstable](https://github.com/NixOS/nixpkgs/tree/1c3fe55ad329cbcb28471bb30f05c9827f724c76).

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [ ] executables tested on ARCHITECTURE
- [x] any change of upstream are verified (*none*)
- [x] the motives for any special packaging choices are documented (*none*)
- [ ] all depending packages build (*already done by @r-ryantm , see above*)
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed (*none*)
- [x] patches that are remotely available are fetched rather than vendored (*none*)

More:

- [x] license still matches upstream
- [x] with proper config file, exim accepts emails via SMTP port 25 and forwards them via `local_delivery` to dovecot

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
