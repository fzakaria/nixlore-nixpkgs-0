From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-plumbing: init at 0.0.3
Date: Sat, 16 Aug 2025 10:42:25 +0000
Message-ID: <434177.rc2280351992@nixpkgs.nixlore.dev>
In-Reply-To: <434177.patch.a8084dbe0233@nixpkgs.nixlore.dev>
References: <434177@nixpkgs.nixlore.dev> <434177.patch.a8084dbe0233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434177#discussion_r2280351992
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-plumbing/package.nix b/pkgs/by-name/ca/cargo-plumbing/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-16rY8uk9ViEaYIqiZHHU1UApAdNXAETqgFzUWNto6po=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ openssl ];
> +

```suggestion

  passthru.updateScript = nix-update-script { };

```

Add `nix-update-script`
