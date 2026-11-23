From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krb5: update upstream patch, revert rebuild avoidance
Date: Mon, 23 Nov 2026 18:49:49 +0000
Message-ID: <590733.c7110714026@nixpkgs.nixlore.dev>
In-Reply-To: <590733@nixpkgs.nixlore.dev>
References: <590733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590733#issuecomment-7110714026
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i don't think so, krb5 is a dependency of curl so it infrecs when i try. frankly, no idea how the freebsd one below works.

even if i don't need tls (because i provide a hash), i get
```
       note: trace involved the following derivations:
       derivation 'krb5-1.22.3'
       derivation 'openssl-3.5.9'
       derivation 'perl-5.42.3'
       derivation 'perl-5.42.3.tar.gz'
       derivation 'curl-8.23.0'
       derivation 'add-libkrb5support-to-gssrpc-library-dependencies.patch'
```

EDIT: actually, for me, the freebsd one *doesn't* work. how joyous. it infrecs the same way if i deconditionalize it. unless the dep tree is different on freebsd than linux. im honestly quite confused.
