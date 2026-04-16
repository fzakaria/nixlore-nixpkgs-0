From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonoscli: init at 0.1.0
Date: Thu, 16 Apr 2026 23:40:22 +0000
Message-ID: <508651.rc3097011132@nixpkgs.nixlore.dev>
In-Reply-To: <508651.patch.c3fee6350608@nixpkgs.nixlore.dev>
References: <508651@nixpkgs.nixlore.dev> <508651.patch.c3fee6350608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508651#discussion_r3097011132
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sonoscli/package.nix b/pkgs/by-name/so/sonoscli/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    installShellCompletion --cmd sonos \
> +      --bash <($out/bin/sonos completion bash) \
> +      --fish <($out/bin/sonos completion fish) \
> +      --zsh  <($out/bin/sonos completion zsh)
> +  '';
> +

```suggestion

  __structuredAttrs = true;

```

ci wants that
