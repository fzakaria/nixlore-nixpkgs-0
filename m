From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sable-next-unwrapped, sable-next: init at 26.12.2
Date: Thu, 22 Oct 2026 12:25:33 +0000
Message-ID: <577286.rc4348270831@nixpkgs.nixlore.dev>
In-Reply-To: <577286@nixpkgs.nixlore.dev>
References: <577286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577286#discussion_r4348270831
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sable-next-unwrapped/deepfilternet.nix b/pkgs/by-name/sa/sable-next-unwrapped/deepfilternet.nix
> @@ -0,0 +1,49 @@
> [...]
> +  inherit src version;
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +
> +  nativeBuildInputs = [ nodejs-slim ];
> +
> +  env.NODE_EXTRA_CA_CERTS = "${cacert}/etc/ssl/certs/ca-bundle.crt";

what's this needed for?
