From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omp: init at 18.1.17
Date: Mon, 24 Aug 2026 14:51:51 +0000
Message-ID: <552262.rc3844621364@nixpkgs.nixlore.dev>
In-Reply-To: <552262@nixpkgs.nixlore.dev>
References: <552262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552262#discussion_r3844621364
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oh/oh-my-pi/package.nix b/pkgs/by-name/oh/oh-my-pi/package.nix
> @@ -0,0 +1,246 @@
> [...]
> +      ''}
> +
> +    mkdir -p "$out/nix-support"
> +    ${
> +      if stdenv.hostPlatform.isLinux then
> +        ''
> +          patchelf --print-rpath "packages/natives/native/${addonName}" \
> +            > "$out/nix-support/embedded-addon-runpath"

Is this not picked up automatically?
