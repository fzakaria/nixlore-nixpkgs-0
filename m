From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocaml_mysql: set pname instead of name
Date: Tue, 03 Feb 2026 19:35:08 +0000
Message-ID: <484543.r3747191207@nixpkgs.nixlore.dev>
In-Reply-To: <484543@nixpkgs.nixlore.dev>
References: <484543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484543#pullrequestreview-3747191207
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

You can use `${finalAttrs.pname}` in the `url`.  Either way, this is fine by me.

Reviewed-by: roconnor <roconnor@users.noreply.github.com>
