From: "Guilvareux" <Guilvareux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notesmd-cli: init at v0.3.5
Date: Mon, 27 Apr 2026 18:05:04 +0000
Message-ID: <512230.rc3149284174@nixpkgs.nixlore.dev>
In-Reply-To: <512230.rc3143305083@nixpkgs.nixlore.dev>
References: <512230@nixpkgs.nixlore.dev> <512230.rc3143305083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512230#discussion_r3149284174
X-GitHub-Login: Guilvareux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/notesmd-cli/package.nix b/pkgs/by-name/no/notesmd-cli/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  fetchFromGitHub,
> +  testers,
> +  notesmd-cli,
> +}:
> +
> +buildGoModule rec {
> +  pname = "notesmd-cli";
> +  version = "v0.3.5";

Ah yes, thank you for catching that.
