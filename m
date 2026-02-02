From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocaml_mysql: set pname instead of name
Date: Mon, 02 Feb 2026 15:17:01 +0000
Message-ID: <484543.c3835774528@nixpkgs.nixlore.dev>
In-Reply-To: <484543@nixpkgs.nixlore.dev>
References: <484543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484543#issuecomment-3835774528
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it we should also replace `stdenv.mkDerivation rec` with `stdenv.mkDerivation (finalAttrs: …`
