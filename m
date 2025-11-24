From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtebench: init at 0.3.1
Date: Mon, 24 Nov 2025 09:56:45 +0000
Message-ID: <464489.rc2555518662@nixpkgs.nixlore.dev>
In-Reply-To: <464489.patch.38f4ad7d7ce3@nixpkgs.nixlore.dev>
References: <464489@nixpkgs.nixlore.dev> <464489.patch.38f4ad7d7ce3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464489#discussion_r2555518662
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vt/vtebench/package.nix b/pkgs/by-name/vt/vtebench/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    repo = "vtebench";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-2uuH7JTilKC+yVY+sMG0lMzLFzRefqEyM/L5gnMDIJw=";
> +  };
> +  cargoHash = "sha256-3PQA5rw5eiqHfQCZPAgN7FF/mPK2YeZd3TT4SCnBp3I=";
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +

```suggestion

  buildInputs = [ bash ];
  
  strictDeps = true;

```

Check shebang of *.sh
