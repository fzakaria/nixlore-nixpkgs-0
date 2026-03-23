From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.malfunction: init at 0.7.1
Date: Mon, 23 Mar 2026 15:37:54 +0000
Message-ID: <501182.r3992628918@nixpkgs.nixlore.dev>
In-Reply-To: <501182@nixpkgs.nixlore.dev>
References: <501182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501182#pullrequestreview-3992628918
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ocaml` and `ppx_optcomp` can be removed from the inputs.

Also, the library appears to be broken with OCaml 5.4 (you may want to make this explicit in the `meta.broken` attribute).
