From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subtui: init at 2.12.2
Date: Wed, 18 Mar 2026 19:22:24 +0000
Message-ID: <501111.rc2955718005@nixpkgs.nixlore.dev>
In-Reply-To: <501111.patch.a139ee4bac40@nixpkgs.nixlore.dev>
References: <501111@nixpkgs.nixlore.dev> <501111.patch.a139ee4bac40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501111#discussion_r2955718005
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/subtui/package.nix b/pkgs/by-name/su/subtui/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    "-X main.Version=v${finalAttrs.version}"
> +    "-X main.Commit=${finalAttrs.src.rev}"
> +  ];
> +
> +  buildInputs = [ pkgs.mpv ];
> +
> +  meta = {
> +    description = "A lightweight Subsonic TUI music player built in Go with scrobbling support.";

```suggestion
    description = "Lightweight Subsonic TUI music player built in Go with scrobbling support";
```
