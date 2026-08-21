From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ceph: 20.2.3 -> 20.2.4
Date: Fri, 21 Aug 2026 03:32:15 +0000
Message-ID: <554686.c5364858474@nixpkgs.nixlore.dev>
In-Reply-To: <554686@nixpkgs.nixlore.dev>
References: <554686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554686#issuecomment-5364858474
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.ceph.com/en/tentacle/rados/operations/health-checks/#auth-insecure-client-key-type

`AUTH_INSECURE_CLIENT_KEY_TYPE`

> Resolving this warning may not be immediately possible if there exists legacy clients that do not understand secure cipher types. If this applies to your situation, muting this warning is recommended.

Seems like the current Linux kernel is such a "legacy client".

So we cannot really write a "clean" test for the Ceph kclient with the new keys yet.
