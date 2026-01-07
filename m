From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansible-language-server: init at 1.2.4
Date: Wed, 07 Jan 2026 09:37:56 +0000
Message-ID: <477453.rc2667712127@nixpkgs.nixlore.dev>
In-Reply-To: <477453.patch.dcf53dce3e6e@nixpkgs.nixlore.dev>
References: <477453@nixpkgs.nixlore.dev> <477453.patch.dcf53dce3e6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477453#discussion_r2667712127
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/ansible-language-server/package.nix b/pkgs/by-name/an/ansible-language-server/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +
> +  buildInputs = [
> +    nodejs
> +    libsecret
> +  ];
> +
> +  # Skip downloading electron and other binaries - we only need the language server
> +  ELECTRON_SKIP_BINARY_DOWNLOAD = "1";

move to env
