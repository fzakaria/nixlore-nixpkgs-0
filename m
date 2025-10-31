From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] prettier: Add official plugins
Date: Fri, 31 Oct 2025 16:33:02 +0000
Message-ID: <442943.rc2482030865@nixpkgs.nixlore.dev>
In-Reply-To: <442943@nixpkgs.nixlore.dev>
References: <442943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442943#discussion_r2482030865
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prettier/plugins/overrides.nix b/pkgs/by-name/pr/prettier/plugins/overrides.nix
> @@ -0,0 +1,23 @@
> +# Do not use overrides in this file to add  `meta.mainProgram` to packages. Use `./main-programs.nix`

Isn't this a no-op right now? If so, can we exclude it until it's needed?
