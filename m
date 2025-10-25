From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: etcd.deps.etcdserver
Date: Sat, 25 Oct 2025 16:00:51 +0000
Message-ID: <454788.c3446864301@nixpkgs.nixlore.dev>
In-Reply-To: <454788@nixpkgs.nixlore.dev>
References: <454788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454788#issuecomment-3446864301
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jcaesar @numkem @Lillecarl Please become etcd maintainers.

The reason default etcd did not bump etcd 3.6 was missing tests. I had a [PR fixing it and bumping etcd](https://github.com/NixOS/nixpkgs/pull/453537). Lillecarl PR conflicted with it. [I'll re-propose it](https://github.com/NixOS/nixpkgs/pull/455578) but it has to be reviewed. No one reviewed previous PR. Once merged, it's time to prepare (test migration) the jump from 3.5 to 3.6. Remember etcd is stateful so we have to be careful. And yes, etcd upkeep is *long delayed*. I do my best given the little time I have to keep it.
