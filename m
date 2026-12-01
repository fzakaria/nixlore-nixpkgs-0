From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.pg_jsonschema: init at 0.3.4
Date: Tue, 01 Dec 2026 08:14:29 +0000
Message-ID: <595493.rc4751069973@nixpkgs.nixlore.dev>
In-Reply-To: <595493.patch.78072d445130@nixpkgs.nixlore.dev>
References: <595493@nixpkgs.nixlore.dev> <595493.patch.78072d445130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595493#discussion_r4751069973
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-pgrx/pinned.nix b/pkgs/development/tools/rust/cargo-pgrx/pinned.nix
> @@ -41,4 +41,10 @@
> [...]
>      cargoHash = "sha256-ZUxcx6AXzv5IahiKl3YfqPh9A9PL/QbL6qcGBdp/hNc=";
>    };
> +
> +  cargo-pgrx_0_20_1 = {
> +    version = "0.20.1";
> +    hash = "sha256-VH1tfvWr54Bp4VGsyjuEdfE1TW0tgvhCCQiDTH2dQ2A=";
> +    cargoHash = "sha256-SVOezOIQwhr9otRQ6vFZaMw0Dywjc8XccmUrIjXj6/I=";
> +  };

We should also bump the default attribute at the same time we add that new version.
