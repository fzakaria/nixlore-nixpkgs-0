From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_27: 1.27.1 -> 1.27.2
Date: Thu, 08 Oct 2026 20:46:16 +0000
Message-ID: <571792.c6068737410@nixpkgs.nixlore.dev>
In-Reply-To: <571792@nixpkgs.nixlore.dev>
References: <571792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571792#issuecomment-6068737410
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`beszel` builds fine on my x86_64-linux machine. i really don't like the idea of flaky SIGSEGVs, but… not sure there's much we can do about it right here, unless you can consistently reproduce it and want to investigate.

`sesh` and `go-mockery` fail due to https://github.com/vektra/mockery/issues/1187 but that's fine, we shouldn't block security updates on this.

`python3{13,14}Packages.textacy` fails transitively via `python3{13,14}Packages.floret`, but that fails even on the parent of this pr.

i think this is good to send.
