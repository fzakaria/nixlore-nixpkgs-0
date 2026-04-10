From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Fri, 10 Apr 2026 18:04:14 +0000
Message-ID: <494583.c4225755518@nixpkgs.nixlore.dev>
In-Reply-To: <494583@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#issuecomment-4225755518
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This suggests we can probably trim the dependencies, but I haven't had the time yet to fully verify it, and we can also do that in a separate PR.

I'd go with a separate PR.

> Please add an explanatory comment here why we have this and what it's good for.

I added [a *README*](https://github.com/benaryorg/nixpkgs/blob/8cb20db4273f788198b50345ca4f8ff0e8f1c8f5/pkgs/by-name/ce/ceph/README.md) which should hopefully cover everything, including the two most common "Ceph broke and my NixOS won't build anymore and I don't know what Ceph is" instances of using *qemu_full* and *samba4Full* which lead to very unexpected issues for users who have never heard of Ceph before ^^"

> Do you still want to do/merge [nixos/ceph: lower memory requirements for tests #334192](https://github.com/NixOS/nixpkgs/pull/334192) later?

I'm not sure.
It was an attempt at reducing the memory footprint to get the *aarch64* build to pass more consistently, but it seems this has sorta solved itself by now?
It also didn't actually work back then, so I'll just close it.
