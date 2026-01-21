From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pdfding: init
Date: Wed, 21 Jan 2026 16:40:13 +0000
Message-ID: <481927.rc2713409440@nixpkgs.nixlore.dev>
In-Reply-To: <481927.rc2713065374@nixpkgs.nixlore.dev>
References: <481927@nixpkgs.nixlore.dev> <481927.rc2713065374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481927#discussion_r2713409440
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdfding/package.nix b/pkgs/by-name/pd/pdfding/package.nix
> @@ -0,0 +1,210 @@
> [...]
> +    changelog = "https://github.com/mrmn2/PdfDing/blob/${finalAttrs.src.rev}/CHANGELOG.md";
> +    description = "Selfhosted PDF manager, viewer and editor offering a seamless user experience on multiple devices";
> +    downloadPage = "https://github.com/mrmn2/PdfDing";
> +    homepage = "https://pdfding.com";
> +    license = lib.licenses.agpl3Only;
> +    mainProgram = "pdfding-manage";
> +    maintainers = with lib.maintainers; [ phanirithvij ];
> +    teams = with lib.teams; [ ngi ];

Not the NGI team (see [discussion and decision](https://github.com/NixOS/nixpkgs/pull/478830))
