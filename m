From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mezzo: remove broken
Date: Mon, 07 Dec 2026 08:02:20 +0000
Message-ID: <595458.rc4822431191@nixpkgs.nixlore.dev>
In-Reply-To: <595458.rc4821997898@nixpkgs.nixlore.dev>
References: <595458@nixpkgs.nixlore.dev> <595458.rc4821997898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595458#discussion_r4822431191
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207080220.4tW8XrbkVewBLHK-UIXF1bWASRLlhv2z84sm2_2xKqs@z>

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -2423,6 +2421,7 @@ let
>            version = "0.5.12";
>            __intentionallyOverridingVersion = true;
>          });
> +        mezzo = throw "mezzo has been removed"; # Added 2026-12-01

This wasn't meant as a joke. The idea is simply to provide some context as to why the package was removed, rather than just stating that it was removed.

I suggest applying the following message
```suggestion
        mezzo = throw "mezzo has been removed because it is incompatible with OCaml >= 4.06 since 2018"; # Added 2026-12-01
```

Désolé du dérangement 😅
