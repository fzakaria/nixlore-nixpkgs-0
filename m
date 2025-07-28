From: "dvn0" <dvn0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anarch-re: init at z2
Date: Mon, 28 Jul 2025 18:35:21 +0000
Message-ID: <429114.rc2237535100@nixpkgs.nixlore.dev>
In-Reply-To: <429114.rc2237473083@nixpkgs.nixlore.dev>
References: <429114@nixpkgs.nixlore.dev> <429114.rc2237473083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429114#discussion_r2237535100
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anarch-re/package.nix b/pkgs/by-name/an/anarch-re/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    repo = "anarch-re";
> +    rev = finalAttrs.version;
> +    hash = "sha256-k8zCLhcynVStaql4eGl0HFrLwF0WWfz4Prxn3x5Exxk=";
> +  };
> +
> +  strictDeps = true;
> +
> +  nativeBuildInputs = [

Okay I think I understand a bit more now. Your derivation was helpful Please take a look at my changes and see if this makes sense. It builds and runs for me.
