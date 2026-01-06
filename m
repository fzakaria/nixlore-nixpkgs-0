From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fetchPypi: stop inheriting format from the main package
Date: Tue, 06 Jan 2026 23:49:31 +0000
Message-ID: <477595.r3632872935@nixpkgs.nixlore.dev>
In-Reply-To: <477595@nixpkgs.nixlore.dev>
References: <477595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477595#pullrequestreview-3632872935
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I am ok with doing this, because it is also what i end up doing within my own [package migration pr to finalAttrs](https://github.com/NixOS/nixpkgs/pull/476981) (see `aerosandbox`).

I dont see someone doing an override on `format` without changing the source, so using `finalAttrs` to retrieve it dont seems useful

Reviewed-by: Sigmanificient <Sigmanificient@users.noreply.github.com>
