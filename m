From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pizauth: backport platform-verifier support commit and bump webpki
Date: Thu, 22 Oct 2026 11:10:57 +0000
Message-ID: <576950.c6339308694@nixpkgs.nixlore.dev>
In-Reply-To: <576950@nixpkgs.nixlore.dev>
References: <576950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576950#issuecomment-6339308694
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can just bump `webpki-roots` to make sure there's no any compromised root certs in the binary. Iopened [a PR](https://github.com/NixOS/nixpkgs/pull/577301) to backport this.
