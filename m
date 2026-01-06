From: "Niols" <Niols@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ppx_deriving_qcheck: 0.7 -> 0.9
Date: Tue, 06 Jan 2026 15:48:08 +0000
Message-ID: <477473.c3715220080@nixpkgs.nixlore.dev>
In-Reply-To: <477473@nixpkgs.nixlore.dev>
References: <477473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477473#issuecomment-3715220080
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update makes me wonder whether we shouldn't try better to keep ppx_deriving_qcheck and qcheck in lockstep (at least the `src`; the versions don't match). Like right now ppx_deriving_qcheck in nixpkgs is broken because it produces qcheck code that is deprecated.
