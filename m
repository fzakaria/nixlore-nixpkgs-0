From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.findlib: drop compiler references from built closures
Date: Mon, 22 Jun 2026 09:54:38 +0000
Message-ID: <534051.c4767045531@nixpkgs.nixlore.dev>
In-Reply-To: <534051@nixpkgs.nixlore.dev>
References: <534051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534051#issuecomment-4767045531
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

simple comparison

```console
$ nix path-info -Sh ./result
/nix/store/wqs3y0fz1iqsdjk615yljc05451dvz2g-ocaml5.4.1-lwt-6.1.2	 389.9 MiB
$ nix path-info -Sh ./result
/nix/store/x8i67k34vigh0xs0w5lwmwzjjywy73gi-ocaml5.4.1-lwt-6.1.2	  49.1 MiB
```
