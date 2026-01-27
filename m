From: "eureka-cpu" <eureka-cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.cmdliner: 1.1.0 -> 2.1.0
Date: Tue, 27 Jan 2026 16:45:02 +0000
Message-ID: <484414.c3806275568@nixpkgs.nixlore.dev>
In-Reply-To: <484414@nixpkgs.nixlore.dev>
References: <484414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484414#issuecomment-3806275568
X-GitHub-Login: eureka-cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess this breaks a lot of things, e.g., `ocamlPackages.index`.

It does cause a large rebuild. `nixpkgs-review` is showing a few errors from `ocamlformat`, butt when I build it locally it works. Should I just continue to include `cmdliner_1_1` for those packages?
