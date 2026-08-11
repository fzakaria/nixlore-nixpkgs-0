From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qaul, qauld: init at 2.0.0-rc.6
Date: Tue, 11 Aug 2026 09:02:20 +0000
Message-ID: <549249.rc3756578369@nixpkgs.nixlore.dev>
In-Reply-To: <549249.patch.e7a14e616d14@nixpkgs.nixlore.dev>
References: <549249@nixpkgs.nixlore.dev> <549249.patch.e7a14e616d14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549249#discussion_r3756578369
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qa/qaul/package.nix b/pkgs/by-name/qa/qaul/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "Internet-independent wireless mesh communication app";
> +    homepage = "https://qaul.net";
> +    changelog = "https://github.com/qaul/qaul.net/blob/v${finalAttrs.version}/CHANGELOG.md";
> +    license = lib.licenses.agpl3Plus;
> +    maintainers = with lib.maintainers; [ lucasew ];

ngi team
