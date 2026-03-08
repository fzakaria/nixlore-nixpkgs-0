From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] iroh-ssh: init at 0.2.9
Date: Sun, 08 Mar 2026 15:43:45 +0000
Message-ID: <488529.rc2902007571@nixpkgs.nixlore.dev>
In-Reply-To: <488529.patch.2e894335cd1a@nixpkgs.nixlore.dev>
References: <488529@nixpkgs.nixlore.dev> <488529.patch.2e894335cd1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488529#discussion_r2902007571
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ir/iroh-ssh/package.nix b/pkgs/by-name/ir/iroh-ssh/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "ssh without ip";
> +    homepage = "https://github.com/rustonbsd/iroh-ssh";
> +    maintainers = "LukeDSchenk";

This should be a list of maintainers (and that's why CI is failing).
