From: "Circuit-Overtime" <Circuit-Overtime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plum: init at 2.2.0
Date: Tue, 24 Nov 2026 13:04:07 +0000
Message-ID: <592489.rc4680375155@nixpkgs.nixlore.dev>
In-Reply-To: <592489.rc4680215795@nixpkgs.nixlore.dev>
References: <592489@nixpkgs.nixlore.dev> <592489.rc4680215795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592489#discussion_r4680375155
X-GitHub-Login: Circuit-Overtime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plum/package.nix b/pkgs/by-name/pl/plum/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  fetchFromGitHub,
> +  versionCheckHook,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "plum";
> +  version = "2.2.0";
> +

updated L: 12 13 with the requested changes added
