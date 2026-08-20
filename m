From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ceph: 20.2.3 -> 20.2.4
Date: Thu, 20 Aug 2026 16:23:53 +0000
Message-ID: <554686.c5358722610@nixpkgs.nixlore.dev>
In-Reply-To: <554686@nixpkgs.nixlore.dev>
References: <554686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554686#issuecomment-5358722610
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the defaults are apparently set to allow the insecure keys, so we'll have to properly set those for the tests to be perfectly fine.
Assuming that the keys are generating with the new keytype, setting the configs to disallow the insecure keys should be enough.

The [docs for all the new warnings](https://docs.ceph.com/en/latest/rados/operations/health-checks/index.html#auth-insecure-keys-creatable) should help, I'm still halfway through upgrading a cluster so I'm a bit occupied and can't give you a full list right away >.<
