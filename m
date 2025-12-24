From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsStatic.opaline
Date: Wed, 24 Dec 2025 10:44:00 +0000
Message-ID: <473684.c3689412286@nixpkgs.nixlore.dev>
In-Reply-To: <473684@nixpkgs.nixlore.dev>
References: <473684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473684#issuecomment-3689412286
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t understand how `pkgsStatic` is supposed to work. It looks like the `opaline` package is called with the usual `ocamlPackages` instead of `pkgsStatic.ocamlPackages`.
