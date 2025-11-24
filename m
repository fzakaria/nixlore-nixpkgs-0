From: "danielo515" <danielo515@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why is promtail under loki package?
Date: Mon, 24 Nov 2025 07:15:32 +0000
Message-ID: <462854.c3569239820@nixpkgs.nixlore.dev>
In-Reply-To: <462854@nixpkgs.nixlore.dev>
References: <462854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462854#issuecomment-3569239820
X-GitHub-Login: danielo515
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > each file was meant for one package.
> 
> And it is. Promtail is built from the same source as Loki, making it one singular package. There are plenty of other examples of this around Nixpkgs, like the `kanidm` package having the Kanidm client and server tooling built into a single derivation, as well as various miscellaneous binaries which are barely related to running either the server or the client in production. They're in the same package because they are built together.

Ok, so the same package can be used to install the different binaries? Or the fact they are subpackages makes it different packages from a single nix source file? 
Sorry for my ignorance, so far I have just been a user of nix, I didn't get into it's internals too much.
