From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] prettier: Add official plugins
Date: Sat, 01 Nov 2025 08:30:44 +0000
Message-ID: <442943.rc2483197062@nixpkgs.nixlore.dev>
In-Reply-To: <442943.rc2482030865@nixpkgs.nixlore.dev>
References: <442943@nixpkgs.nixlore.dev> <442943.rc2482030865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442943#discussion_r2483197062
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prettier/plugins/overrides.nix b/pkgs/by-name/pr/prettier/plugins/overrides.nix
> @@ -0,0 +1,23 @@
> +# Do not use overrides in this file to add  `meta.mainProgram` to packages. Use `./main-programs.nix`

OK, looks like all the extra code is node2nix's, let's just keep it if other reviewers agree. I'm not sure what the norm is.
