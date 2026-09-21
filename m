From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: fix eval
Date: Mon, 21 Sep 2026 12:53:04 +0000
Message-ID: <565449.c5760792427@nixpkgs.nixlore.dev>
In-Reply-To: <565449@nixpkgs.nixlore.dev>
References: <565449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565449#issuecomment-5760792427
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test that broke was `options-doc-regression` from the tests and it seem sto be a regression test just for the thing we ran into, leaking `hostPkgs` into the manual in some way.
