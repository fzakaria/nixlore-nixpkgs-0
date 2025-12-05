From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cargo-auditable: Refactor & clean-up, to by-name, 0.6.5 -> 0.7.2
Date: Fri, 05 Dec 2025 16:45:37 +0000
Message-ID: <464651.rc2593312781@nixpkgs.nixlore.dev>
In-Reply-To: <464651.patch.41a36d34dc0e@nixpkgs.nixlore.dev>
References: <464651@nixpkgs.nixlore.dev> <464651.patch.41a36d34dc0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464651#discussion_r2593312781
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-auditable/package.nix b/pkgs/by-name/ca/cargo-auditable/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    auditable-bootstrap = bootstrap;
> +  };
> +
> +  version = "0.7.2";
> +  hash = "sha256-hR6PjTOps8JSM7UbfGlCoZmmwtWExVqYwh4lxDiFWdc=";
> +  cargoHash = "sha256-JEfnUJ9J6Xak3AOCwQCnu+v+3Wl3QbXX20qVFWB6040=";
> +
> +  # cargo-auditable cannot be built with cargo-auditable until cargo-auditable is built

truer words
