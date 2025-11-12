From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octotype: init at 0.8.0
Date: Wed, 12 Nov 2025 07:03:36 +0000
Message-ID: <456312.rc2517148919@nixpkgs.nixlore.dev>
In-Reply-To: <456312.patch.6305caae335a@nixpkgs.nixlore.dev>
References: <456312@nixpkgs.nixlore.dev> <456312.patch.6305caae335a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456312#discussion_r2517148919
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/octotype/package.nix b/pkgs/by-name/oc/octotype/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    pkg-config
> +    makeWrapper
> +  ];
> +
> +  postInstall = ''
> +    install -Dm644 modes/default.toml $out/share/octotype/modes/default.toml
> +    install -Dm644 modes/perfectionism.toml $out/share/octotype/modes/perfectionism.toml
> +    install -Dm644 modes/wordcount.toml $out/share/octotype/modes/wordcount.toml

```suggestion
    install -Dm644 modes/wordcount.toml $out/share/octotype/modes/wordrace.toml
```
seems like wordcount does not exist anymore in the upstream repo, looks like wordrace is replacing it
