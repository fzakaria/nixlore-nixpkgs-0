From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.goblint-cil: init at 2.0.6
Date: Fri, 12 Dec 2025 06:01:45 +0000
Message-ID: <467888.c3645045170@nixpkgs.nixlore.dev>
In-Reply-To: <467888@nixpkgs.nixlore.dev>
References: <467888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467888#issuecomment-3645045170
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This kind of issue is usually solved by “wrapping” binaries. See `pkgs/development/ocaml-modules/bap/default.nix` for instance for inspiration.
