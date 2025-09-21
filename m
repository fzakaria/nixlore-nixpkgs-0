From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kb-python: init at 0.30.1
Date: Sun, 21 Sep 2025 11:10:33 +0000
Message-ID: <438016.rc2366179927@nixpkgs.nixlore.dev>
In-Reply-To: <438016.rc2365799008@nixpkgs.nixlore.dev>
References: <438016@nixpkgs.nixlore.dev> <438016.rc2365799008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438016#discussion_r2366179927
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ngs-tools/default.nix b/pkgs/development/python-modules/ngs-tools/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Reusable tools for working with next-generation sequencing (NGS) data";
> +    downloadPage = "https://github.com/Lioscro/ngs-tools";
> +    homepage = "https://ngs-tools.readthedocs.io/";

Thanks for the review!
