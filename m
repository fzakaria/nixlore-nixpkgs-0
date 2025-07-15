From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magic-trace: 1.2.3 -> 1.2.4
Date: Tue, 15 Jul 2025 06:02:16 +0000
Message-ID: <425102.rc2206472624@nixpkgs.nixlore.dev>
In-Reply-To: <425102.patch.957fc360b99b@nixpkgs.nixlore.dev>
References: <425102@nixpkgs.nixlore.dev> <425102.patch.957fc360b99b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425102#discussion_r2206472624
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/magic-trace/default.nix b/pkgs/development/ocaml-modules/magic-trace/default.nix
> @@ -14,19 +15,20 @@
>    ppx_jane,
>    re,
>    shell ? null,
> +  zstandard,

```suggestion
  zstandard ? null,
```

This fixes evaluation with legacy versions of OCaml.
