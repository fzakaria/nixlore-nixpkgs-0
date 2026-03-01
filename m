From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dasel: document v2 to v3 breaking changes
Date: Sun, 01 Mar 2026 09:10:48 +0000
Message-ID: <481541.rc2868688194@nixpkgs.nixlore.dev>
In-Reply-To: <481541.rc2868685892@nixpkgs.nixlore.dev>
References: <481541@nixpkgs.nixlore.dev> <481541.rc2868685892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481541#discussion_r2868688194
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dasel/package.nix b/pkgs/by-name/da/dasel/package.nix
> @@ -3,43 +3,33 @@
> [...]
>    ldflags = [
>      "-s"
>      "-w"
> -    "-X github.com/tomwright/dasel/v2/internal.Version=${finalAttrs.version}"
> +    "-X github.com/tomwright/dasel/v3/internal.Version=${finalAttrs.version}"
>    ];
>  
> -  nativeBuildInputs = [ installShellFiles ];

dasel 3 no longer provides shell completion.
