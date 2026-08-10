From: "plrigaux" <plrigaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sysd-manager: init at 2.20.10
Date: Mon, 10 Aug 2026 13:17:59 +0000
Message-ID: <550950.rc3749825609@nixpkgs.nixlore.dev>
In-Reply-To: <550950.rc3746350068@nixpkgs.nixlore.dev>
References: <550950@nixpkgs.nixlore.dev> <550950.rc3746350068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550950#discussion_r3749825609
X-GitHub-Login: plrigaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sysd-manager/package.nix b/pkgs/by-name/sy/sysd-manager/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "plrigaux";
> +    repo = "sysd-manager";
> +    rev = "48d8968b879f7d9523faa4e8664443a672c9741a";
> +    hash = "sha256-FkqWQ66QdUCo9eXtfwxP5IRB5elZn1F0GtED67fvnyA=";
> +  };
> +
> +  cargoLock.lockFile = "${finalAttrs.src}/Cargo.lock";

This make my flow more tedious. Having to find the cargo lock hash each time, if it can be avoided.
