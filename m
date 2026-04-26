From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notesmd-cli: init at v0.3.5
Date: Sun, 26 Apr 2026 09:56:26 +0000
Message-ID: <512230.rc3143305083@nixpkgs.nixlore.dev>
In-Reply-To: <512230.patch.cacd07dc3288@nixpkgs.nixlore.dev>
References: <512230@nixpkgs.nixlore.dev> <512230.patch.cacd07dc3288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512230#discussion_r3143305083
X-GitHub-Login: tbutter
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

The rev attribute for fetchFromGitHub below adds a "v" in front of the version. The version here should be "0.3.5" to make fetchFromGitHub work.
