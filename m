From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/scion: use new json schema and update CLI flags
Date: Mon, 24 Aug 2026 14:33:13 +0000
Message-ID: <555078.c5396719647@nixpkgs.nixlore.dev>
In-Reply-To: <555078@nixpkgs.nixlore.dev>
References: <555078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555078#issuecomment-5396719647
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed that since the version of the tutorial that this test was built with[^1], the version in `master`[^2]

[^1]: https://github.com/scionproto/scion/blob/27983125bccac6b84d1f96f406853aab0e460405/doc/tutorials/deploy.rst#sample-scion-demo-topology

[^2]: https://github.com/scionproto/scion/blob/master/doc/tutorials/deploy.rst#infrastructure

shows some differences in the IP addresses of the hosts (the test diverged from those anyway), but most importantly, the **ISD** has gone from 42 to 15.

I have no idea of the semantics, so how important it is that we udpate the test as well?
