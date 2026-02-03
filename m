From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocaml_mysql: set pname instead of name
Date: Tue, 03 Feb 2026 19:40:13 +0000
Message-ID: <484543.c3843279769@nixpkgs.nixlore.dev>
In-Reply-To: <484543@nixpkgs.nixlore.dev>
References: <484543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484543#issuecomment-3843279769
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can use `${finalAttrs.pname}` in the `url`. Either way, this is fine by me.

That's an antipattern that we want to get rid of. see #277994
