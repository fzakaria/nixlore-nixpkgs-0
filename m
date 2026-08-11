From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qaul, qauld: init at 2.0.0-rc.6
Date: Tue, 11 Aug 2026 09:02:27 +0000
Message-ID: <549249.rc3756578963@nixpkgs.nixlore.dev>
In-Reply-To: <549249.patch.8fe3d8e73f16@nixpkgs.nixlore.dev>
References: <549249@nixpkgs.nixlore.dev> <549249.patch.8fe3d8e73f16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549249#discussion_r3756578963
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qa/qauld/package.nix b/pkgs/by-name/qa/qauld/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "Internet-independent wireless mesh communication daemon and CLI tools";
> +    homepage = "https://qaul.net";
> +    changelog = "https://github.com/qaul/qaul.net/blob/v${finalAttrs.version}/CHANGELOG.md";
> +    license = lib.licenses.agpl3Plus;
> +    maintainers = with lib.maintainers; [ lucasew ];

ngi team
