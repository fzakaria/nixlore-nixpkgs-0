From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ceph: Build with Python 3.12
Date: Sat, 29 Nov 2025 19:37:00 +0000
Message-ID: <455889.c3591891393@nixpkgs.nixlore.dev>
In-Reply-To: <455889@nixpkgs.nixlore.dev>
References: <455889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455889#issuecomment-3591891393
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Which means we're back here:

https://github.com/pyca/cryptography/issues/12080#issuecomment-2510243984

https://github.com/NixOS/nixpkgs/issues/380823#issuecomment-3451023125

https://github.com/ceph/ceph/pull/62951

@benaryorg

> Ideally we could just apply [ceph#62951](https://redirect.github.com/ceph/ceph/pull/62951) onto the latest squid release (i.e. adding it as a fetchpatch or such in https://github.com/NixOS/nixpkgs/pull/455889), although I think we also need [ceph#65959](https://redirect.github.com/ceph/ceph/pull/65959) for this to work properly.

Giving this a shot now.
