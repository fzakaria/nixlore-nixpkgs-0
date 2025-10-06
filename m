From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ntrviewer-hr: init at 0.3.5.6
Date: Mon, 06 Oct 2025 19:37:43 +0000
Message-ID: <440787.rc2408168988@nixpkgs.nixlore.dev>
In-Reply-To: <440787.patch.79776597f666@nixpkgs.nixlore.dev>
References: <440787@nixpkgs.nixlore.dev> <440787.patch.79776597f666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440787#discussion_r2408168988
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nt/ntrviewer-hr/package.nix b/pkgs/by-name/nt/ntrviewer-hr/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +  };
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "ntrviewer-hr";
> +  version = "${version}";
> +
> +  src = srcs.src;
> +

```suggestion

  strictDeps = true;

```

Enforces correctness for `buildInputs`/`nativeBuildInputs`, `vulkan-headers` also need to be moved to `buildInputs`.
