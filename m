From: "redianthus" <redianthus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocb: init at 0.2
Date: Mon, 17 Nov 2025 17:28:11 +0000
Message-ID: <458144.c3543064050@nixpkgs.nixlore.dev>
In-Reply-To: <458144@nixpkgs.nixlore.dev>
References: <458144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458144#issuecomment-3543064050
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you should remove the unneeded minimalOCamlVersion

I already fixed the minimal OCaml version, it is now `4.05`, matching upstream.

> the spurious dependencies

As I said, they are not spurious, the program actually uses them (not in `src/dune` but in `src/bin/dune`).
