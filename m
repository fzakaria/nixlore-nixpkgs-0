From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] iroh-ssh: init at 0.2.9
Date: Sun, 08 Mar 2026 15:42:04 +0000
Message-ID: <488529.rc2902004954@nixpkgs.nixlore.dev>
In-Reply-To: <488529.patch.2e894335cd1a@nixpkgs.nixlore.dev>
References: <488529@nixpkgs.nixlore.dev> <488529.patch.2e894335cd1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488529#discussion_r2902004954
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ir/iroh-ssh/package.nix b/pkgs/by-name/ir/iroh-ssh/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    tag = finalAttrs.version;
> +    hash = "sha256-jKJ0dathwsFif2N/X4CnMAG74h0h/5hnuWWwbJrbU18=";
> +  };
> +
> +  cargoHash = "sha256-KZu4HA5E9R4sdBW5cdhyA5E2bo2YN2TPSKDlJuzDGnU=";
> +
> +  nativeBuildInputs = [
> +    autoAddDriverRunpath

Why is this needed? Seems like something related to graphics drivers?
