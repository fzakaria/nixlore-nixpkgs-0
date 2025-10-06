From: "i-am-logger" <i-am-logger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp-terminal-preview: init at 0.2025.10.01.08.12.preview_02
Date: Mon, 06 Oct 2025 02:56:06 +0000
Message-ID: <448644.rc2404837581@nixpkgs.nixlore.dev>
In-Reply-To: <448644.rc2404589096@nixpkgs.nixlore.dev>
References: <448644@nixpkgs.nixlore.dev> <448644.rc2404589096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448644#discussion_r2404837581
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/warp-terminal-preview/package.nix b/pkgs/by-name/wa/warp-terminal-preview/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +      runHook preInstall
> +
> +      mkdir $out
> +      cp -r opt usr/* $out
> +
> +    ''
> +    + lib.optionalString waylandSupport ''
> +      wrapProgram $out/bin/warp-terminal-preview --set WARP_ENABLE_WAYLAND 1

yes, i actually removed it by error, will add it and i can wrap the executable with a script to make it work in runtime
