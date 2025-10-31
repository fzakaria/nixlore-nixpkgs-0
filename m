From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fakehttp: init at 0.9.18
Date: Fri, 31 Oct 2025 04:24:09 +0000
Message-ID: <457016.rc2480130305@nixpkgs.nixlore.dev>
In-Reply-To: <457016.rc2479971212@nixpkgs.nixlore.dev>
References: <457016@nixpkgs.nixlore.dev> <457016.rc2479971212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457016#discussion_r2480130305
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fakehttp/package.nix b/pkgs/by-name/fa/fakehttp/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ];
> +
> +  installFlags = [ "PREFIX=$(out)" ];
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +
> +  passthru.passthru.updateScript = nix-update-script { };

oh my...🤦sorry
