From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] finufft: init at 2.5.1
Date: Mon, 07 Sep 2026 15:07:53 +0000
Message-ID: <560821.rc3950926635@nixpkgs.nixlore.dev>
In-Reply-To: <560821.rc3950886041@nixpkgs.nixlore.dev>
References: <560821@nixpkgs.nixlore.dev> <560821.rc3950886041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560821#discussion_r3950926635
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/finufft/package.nix b/pkgs/by-name/fi/finufft/package.nix
> @@ -0,0 +1,148 @@
> [...]
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "Non-uniform fast Fourier transform library of types 1, 2, 3 in dimensions 1, 2, 3 on the CPU or GPU";
> +    homepage = "https://finufft.readthedocs.io/en/latest/index.html";
> +    downloadPage = "https://github.com/flatironinstitute/finufft";
> +    changelog = "https://github.com/flatironinstitute/finufft/blob/${finalAttrs.src.rev}/CHANGELOG";

In this case no, as this link would still be working when overriding `src` with something that provides the `rev` field but not `tag`.
