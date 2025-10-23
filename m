From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: etcd.deps.etcdserver
Date: Thu, 23 Oct 2025 07:09:30 +0000
Message-ID: <454788.c3435468436@nixpkgs.nixlore.dev>
In-Reply-To: <454788@nixpkgs.nixlore.dev>
References: <454788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454788#issuecomment-3435468436
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at it, it seems that upstream decided that Go 1.25.2 is… not supported.
https://github.com/etcd-io/etcd/pull/20775#issuecomment-3404380706
