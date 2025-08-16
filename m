From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-tui: init at 0.6.0
Date: Sat, 16 Aug 2025 12:00:34 +0000
Message-ID: <434081.rc2280395147@nixpkgs.nixlore.dev>
In-Reply-To: <434081.patch.342d1b05d683@nixpkgs.nixlore.dev>
References: <434081@nixpkgs.nixlore.dev> <434081.patch.342d1b05d683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434081#discussion_r2280395147
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radicle-tui/package.nix b/pkgs/by-name/ra/radicle-tui/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    description = "Radicle TUI";
> +    homepage = "https://radicle.xyz";
> +    license = with lib.licenses; [
> +      asl20 # or
> +      mit
> +    ];
> +    maintainers = with lib.maintainers; [ matthiasbeyer ];
> +    mainProgram = "radicle-tui";

```suggestion
    mainProgram = "rad-tui";
```

Specified in `Cargo.toml`:

```toml
[[bin]]
name = "rad-tui"
path = "bin/main.rs"
required-features = ["bin"]
```
