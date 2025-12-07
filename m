From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helium-browser: init at 0.7.1.1
Date: Sun, 07 Dec 2025 13:06:16 +0000
Message-ID: <468671.rc2596296148@nixpkgs.nixlore.dev>
In-Reply-To: <468671.patch.e1687bea43ce@nixpkgs.nixlore.dev>
References: <468671@nixpkgs.nixlore.dev> <468671.patch.e1687bea43ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468671#discussion_r2596296148
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/helium-browser/default.nix b/pkgs/applications/networking/browsers/helium-browser/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Internet without interruptions - A privacy-focused browser";
> +    homepage = "https://github.com/imputnet/helium-linux";
> +    license = licenses.gpl3Only;
> +    platforms = [ "x86_64-linux" ];
> +    maintainers = with maintainers; [ sharifmdathar ];

The maintainer `sharifmdathar` is referenced but does not exist in `maintainers/maintainer-list.nix`. According to the PR description, this maintainer entry should have been added to the maintainer list. Please ensure the maintainer entry is added to `maintainers/maintainer-list.nix` before this package can be merged.
