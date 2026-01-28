From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.xmlm: set pname instead of name
Date: Wed, 28 Jan 2026 07:07:54 +0000
Message-ID: <484539.c3809383755@nixpkgs.nixlore.dev>
In-Reply-To: <484539@nixpkgs.nixlore.dev>
References: <484539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484539#issuecomment-3809383755
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please keep the correct pname: `ocaml${ocaml.version}-${pname}`.

`ocaml${ocaml.version}-` should not be part of `pname`, `pname` should just be the upstream package name without any prefix or suffix added onto it, those can be added to `name` but not to `pname`.
