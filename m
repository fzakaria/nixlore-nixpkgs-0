From: "lucasbergman" <lucasbergman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openarc: init at 1.3.0
Date: Mon, 12 Jan 2026 17:08:05 +0000
Message-ID: <479404.rc2683150895@nixpkgs.nixlore.dev>
In-Reply-To: <479404.rc2683113435@nixpkgs.nixlore.dev>
References: <479404@nixpkgs.nixlore.dev> <479404.rc2683113435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479404#discussion_r2683150895
X-GitHub-Login: lucasbergman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openarc/package.nix b/pkgs/by-name/op/openarc/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  buildInputs = [
> +    jansson
> +    libidn2
> +    libmilter
> +    openssl
> +  ];
> +
> +  configureFlags = [ "--with-libjansson" ];

Thanks, removed. Huh, I wonder how that got in there in the first place? 🤷‍♂️
