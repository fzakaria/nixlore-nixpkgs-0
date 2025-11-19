From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why is promtail under loki package?
Date: Wed, 19 Nov 2025 11:32:01 +0000
Message-ID: <462854.c3552198710@nixpkgs.nixlore.dev>
In-Reply-To: <462854@nixpkgs.nixlore.dev>
References: <462854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462854#issuecomment-3552198710
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> each file was meant for one package.

And it is. Promtail is built from the same source as Loki, making it one singular package. There are plenty of other examples of this around Nixpkgs, like the `kanidm` package having the Kanidm client and server tooling built into a single derivation, as well as various miscellaneous binaries which are barely related to running either the server or the client in production. They're in the same package because they are built together.
