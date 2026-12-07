From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mezzo: remove broken
Date: Mon, 07 Dec 2026 07:23:44 +0000
Message-ID: <595458.rc4822124238@nixpkgs.nixlore.dev>
In-Reply-To: <595458.rc4821997898@nixpkgs.nixlore.dev>
References: <595458@nixpkgs.nixlore.dev> <595458.rc4821997898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595458#discussion_r4822124238
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -2423,6 +2421,7 @@ let
>            version = "0.5.12";
>            __intentionallyOverridingVersion = true;
>          });
> +        mezzo = throw "mezzo has been removed"; # Added 2026-12-01

Is this a joke? (I don’t find it very funny…)
