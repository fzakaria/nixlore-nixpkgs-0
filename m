From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.luv: 0.5.12 -> 0.5.14
Date: Wed, 08 Apr 2026 19:45:34 +0000
Message-ID: <503553.c4209140105@nixpkgs.nixlore.dev>
In-Reply-To: <503553@nixpkgs.nixlore.dev>
References: <503553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503553#issuecomment-4209140105
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no need to duplicate the file: you can describe two versions of the same libraries within a single file using a few conditional constructs such as `if` and `lib.optional`. Also, while you are at it, you may want to clean a bit the derivation (remove the redundant `minimalOCamlVersion`, simplify the value of `doCheck`, etc.).
