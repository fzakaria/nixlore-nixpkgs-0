From: "debling" <debling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jol-cli: init at 0.17
Date: Mon, 04 Aug 2025 00:26:18 +0000
Message-ID: <430726.rc2250203575@nixpkgs.nixlore.dev>
In-Reply-To: <430726.rc2250136560@nixpkgs.nixlore.dev>
References: <430726@nixpkgs.nixlore.dev> <430726.rc2250136560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430726#discussion_r2250203575
X-GitHub-Login: debling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/jol-cli/package.nix b/pkgs/by-name/jo/jol-cli/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  dontUnpack = true;
> +  phases = [ "installPhase" ];
> +
> +  installPhase = ''

Added the runHook pre and post. I did not know about this footgun. I ended up reading about it on Discourse and other PRs to understand the problem. Thank you so much for catching it.
