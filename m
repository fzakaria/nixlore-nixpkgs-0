From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] exim: 4.99.1 -> 4.99.2
Date: Fri, 01 May 2026 17:45:34 +0000
Message-ID: <515477.r4212489368@nixpkgs.nixlore.dev>
In-Reply-To: <515477@nixpkgs.nixlore.dev>
References: <515477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515477#pullrequestreview-4212489368
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/755f5aa91337890c432639c60b6064bb7fe67769/pkgs#package-updates

Everything below built/tested on `x86_64-linux` (within NixOS 25.11) after cherry-picking [the commit](https://github.com/NixOS/nixpkgs/pull/515477/commits/f11a8ad7deec432e63d0b034cc3f6dc34cb834a3) onto [current nixos-25.11](https://github.com/NixOS/nixpkgs/tree/755f5aa91337890c432639c60b6064bb7fe67769).

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [ ] executables tested on ARCHITECTURE
- [x] any change of upstream are verified (*none*)
- [x] the motives for any special packaging choices are documented (*none*)
- [ ] all depending packages build
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed (*none*)
- [x] patches that are remotely available are fetched rather than vendored (*none*)

More:

- [x] license still matches upstream (as it did in https://github.com/NixOS/nixpkgs/pull/514915#pullrequestreview-4206993891 )
- [x] with proper config file, exim accepts emails via SMTP port 25 and forwards them via `local_delivery` to dovecot

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
