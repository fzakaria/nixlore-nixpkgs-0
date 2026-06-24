From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jack-client: init at 0.5.5
Date: Wed, 24 Jun 2026 09:12:30 +0000
Message-ID: <533115.rc3465911696@nixpkgs.nixlore.dev>
In-Reply-To: <533115.rc3465853207@nixpkgs.nixlore.dev>
References: <533115@nixpkgs.nixlore.dev> <533115.rc3465853207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533115#discussion_r3465911696
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jack-client/default.nix b/pkgs/development/python-modules/jack-client/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +    description = "JACK Audio Connection Kit client for Python";
> +    homepage = "https://jackclient-python.readthedocs.io/";
> +    changelog = "https://jackclient-python.readthedocs.io/en/${finalAttrs.version}/version-history.html";
> +    license = lib.licenses.mit;
> +    maintainers = [ lib.maintainers.unclechu ];
> +    # Could just use libjack2.meta.platforms here but dummy JACK server for the
> +    # tests is failing to start on x86_64-darwin & aarch64-darwin.
> +    # See https://github.com/NixOS/nixpkgs/pull/533115#issuecomment-4761545926

Applied
