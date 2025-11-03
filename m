From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] umka-lang: init at 1.5.4
Date: Mon, 03 Nov 2025 06:09:09 +0000
Message-ID: <457910.rc2485401789@nixpkgs.nixlore.dev>
In-Reply-To: <457910@nixpkgs.nixlore.dev>
References: <457910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457910#discussion_r2485401789
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umka/package.nix b/pkgs/by-name/um/umka/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "vtereshkov";
> +    repo = "umka-lang";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-UerEmJdD0/Hx/Pqw3NI3cZwjkX9lRWqI5rL0GGYKFwc=";
> +  };
> +
> +  outputs = [

Do we really need output splitting? The main motivation is to save disk space, but it's not the case here.
