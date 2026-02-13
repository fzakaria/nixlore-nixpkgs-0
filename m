From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dune: 3.20.2 -> 3.21.1
Date: Fri, 13 Feb 2026 05:13:24 +0000
Message-ID: <489721.c3894935962@nixpkgs.nixlore.dev>
In-Reply-To: <489721@nixpkgs.nixlore.dev>
References: <489721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489721#issuecomment-3894935962
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also breaks `ocamlPackages.stdune` which now depends on two new libraries: `fs-io` and `top-closure`.
