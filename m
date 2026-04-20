From: "Inarizxc" <Inarizxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsv: init at 0.1.15
Date: Mon, 20 Apr 2026 13:53:39 +0000
Message-ID: <498803.rc3111160536@nixpkgs.nixlore.dev>
In-Reply-To: <498803.rc3110244502@nixpkgs.nixlore.dev>
References: <498803@nixpkgs.nixlore.dev> <498803.rc3110244502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498803#discussion_r3111160536
X-GitHub-Login: Inarizxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ls/lsv/package.nix b/pkgs/by-name/ls/lsv/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    owner = "SecretDeveloper";
> +    repo = "lsv";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-Q8UCjGY1h0r61+xp8jGwDUHF/M/7lWZNw6iwZMjTiPE=";
> +  };
> +
> +  cargoHash = "sha256-o2LLUTijzCqlyoKrO+Fv6m7DneTnm+BnA8Q943Oo37E=";
> +

Do I need to add `nix-update-script` to the parameters?
