From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsmasq: 2.91 -> 2.92
Date: Sat, 17 Jan 2026 09:40:11 +0000
Message-ID: <480262.r3673678403@nixpkgs.nixlore.dev>
In-Reply-To: <480262@nixpkgs.nixlore.dev>
References: <480262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480262#pullrequestreview-3673678403
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/e4bae1bd10c9c57b2cf517953ab70060a828ee6f/pkgs#package-updates

##### Reviewed points

Everything below tested on `x86_64-linux`, after cherry-picking the pull request at hand onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/e4bae1bd10c9c57b2cf517953ab70060a828ee6f):

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on `x86_64-linux`
- [ ] executables tested on ARCHITECTURE
- [x] any change of upstream are verified  (*none*)
- [x] the motives for any special packaging choices are documented  (*none*)
- [ ] all depending packages build
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed  (*none*)
- [x] patches that are remotely available are fetched rather than vendored  (*none*)

More: I was able to network-boot a qemu vm using dnsmasq's DHCP and TFTP capabilities.

##### Possible improvements

*   According to the [homepage](https://thekelleys.org.uk/dnsmasq/doc.html):

    > Dnsmasq is distributed under the GPL, version 2 or version 3 at your discretion.

    Is this a case where two licenses should be listed in `meta.license`?

*   According to [contribution conventions](https://github.com/NixOS/nixpkgs/tree/e4bae1bd10c9c57b2cf517953ab70060a828ee6f/CONTRIBUTING.md#changes-causing-mass-rebuilds), this pull request might also target `master`.  But for me, `staging` is also alright :-)

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
