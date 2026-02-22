From: "artur-sannikov" <artur-sannikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] act3: init at 2.0.0
Date: Sun, 22 Feb 2026 19:24:24 +0000
Message-ID: <493037.rc2838403361@nixpkgs.nixlore.dev>
In-Reply-To: <493037.rc2838306033@nixpkgs.nixlore.dev>
References: <493037@nixpkgs.nixlore.dev> <493037.rc2838306033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493037#discussion_r2838403361
X-GitHub-Login: artur-sannikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/act3/package.nix b/pkgs/by-name/ac/act3/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    owner = "dhth";
> +    repo = "act3";
> +    rev = "v${finalAttrs.version}";
> +    sha256 = "sha256-GE9f4hm+R4G4NCqdPN6h5MTZqMVLkrdMnc20bOZGcu4=";
> +  };
> +
> +  vendorHash = "sha256-+WSWlmxQTryLrpeloYdupyMibsgFYpjSuDvW+if3IHE=";
> +

There were  run automatically during the build. It's also mentioned in the docs: https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/go.section.md#skipping-tests-ssec-skip-go-tests
