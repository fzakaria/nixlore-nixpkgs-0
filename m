From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] rimsort: 1.0.76 -> 1.14.1, remove weirdrock from maintainers
Date: Sun, 13 Sep 2026 20:12:39 +0000
Message-ID: <528328.c5655819680@nixpkgs.nixlore.dev>
In-Reply-To: <528328@nixpkgs.nixlore.dev>
References: <528328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528328#issuecomment-5655819680
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > There are no packages called `steamworkspy` and `gevent-eventemitter`.
>
> Hey. I do not understand your point. These packages exist:
>
>     * https://github.com/rossengeorgiev/gevent-eventemitter
>
>     * https://github.com/philippj/SteamworksPy
>
>
> Could you clarify?

`steamworkspy` and `gevent-eventemitter` are not the correct attribute names for these packages. They are `python3Packages.steamworkspy` and `python3Packages.gevent-eventemitter` respectively.
```
puna@Carlos:~/Development/nixpkgs
↪ nix-build --no-out-link . -A steamworkspy
error: attribute 'steamworkspy' in selection path 'steamworkspy' not found inside path '', whose contents are: { _type = "pkgs"; AAAAAASomeThingsFailToEvaluate = «thunk»; CuboCore = «thunk»; OVMF = «thunk»; OVMF-amdsev = «thunk»; OVMF-cloud-hypervisor = «thunk»; OVMF-inteltdx = «thunk»; OVMF-xen = «thunk»; OVMFFull = «thunk»; R = «thunk»; «25431 attributes elided» }
       Did you mean steamworks?

puna@Carlos:~/Development/nixpkgs
↪ nix-build --no-out-link . -A gevent-eventemitter
error: attribute 'gevent-eventemitter' in selection path 'gevent-eventemitter' not found inside path '', whose contents are: { _type = "pkgs"; AAAAAASomeThingsFailToEvaluate = «thunk»; CuboCore = «thunk»; OVMF = «thunk»; OVMF-amdsev = «thunk»; OVMF-cloud-hypervisor = «thunk»; OVMF-inteltdx = «thunk»; OVMF-xen = «thunk»; OVMFFull = «thunk»; R = «thunk»; «25431 attributes elided» }
```
https://github.com/user-attachments/assets/46447e71-6f5e-416b-9d29-a9e18a624dfb
https://github.com/user-attachments/assets/44683359-e53c-450e-925e-8fe7addb0a02

Please adjust the names in your commit titles.
