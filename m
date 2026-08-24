From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surge-downloader: init at 0.12.1
Date: Mon, 24 Aug 2026 17:40:59 +0000
Message-ID: <488785.rc3845975582@nixpkgs.nixlore.dev>
In-Reply-To: <488785.patch.02353e176cab@nixpkgs.nixlore.dev>
References: <488785@nixpkgs.nixlore.dev> <488785.patch.02353e176cab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488785#discussion_r3845975582
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surge-downloader/package.nix b/pkgs/by-name/su/surge-downloader/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  ];
> +
> +  # tests are mostly stress-tests
> +  doCheck = false;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {

Please add a changelog entry here pointing to `https://github.com/SurgeDM/Surge/releases/tag/${finalAttrs.src.tag}`.

If a changelog.md file existed the correct way would be to use `${finalAttrs.src.rev}` so that changing tag to rev still works. But in this case I think it is best to leave it as `finalAttrs.src.tag`.
