From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yggdrasil-keygen: init at 0.3.0
Date: Fri, 12 Sep 2025 08:33:35 +0000
Message-ID: <440910.rc2343434830@nixpkgs.nixlore.dev>
In-Reply-To: <440910.rc2343427453@nixpkgs.nixlore.dev>
References: <440910@nixpkgs.nixlore.dev> <440910.rc2343427453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440910#discussion_r2343434830
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yg/yggdrasil-keygen/package.nix b/pkgs/by-name/yg/yggdrasil-keygen/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-PKhKdSX/7Frrh5+6Wpr03fzBN2A2lDCvL63igoTlXYI=";
> +
> +  meta = {
> +    description = "A small executable to generate yggdrasil keys";
> +    homepage = "https://github.com/jcgruenhage/yggdrasil-keygen";
> +    changelog = "https://github.com/jcgruenhage/yggdrasil-keygen/blob/${src.rev}/CHANGELOG.md";

no need
