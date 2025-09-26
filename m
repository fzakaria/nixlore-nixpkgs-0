From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocamlify: 0.0.2 -> 0.1.0
Date: Fri, 26 Sep 2025 09:37:59 +0000
Message-ID: <446289.r3271228290@nixpkgs.nixlore.dev>
In-Reply-To: <446289@nixpkgs.nixlore.dev>
References: <446289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446289#pullrequestreview-3271228290
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks like a bad idea. The `ocamlify` package is currently used in `nixpkgs` for OCaml < 5: this PR breaks these uses.

What is the rationale for adding this package (ocamlify for OCaml ≥ 5)?
