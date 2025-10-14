From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speakeasy-cli: init at 1.636.3
Date: Tue, 14 Oct 2025 06:26:21 +0000
Message-ID: <451628.rc2428043711@nixpkgs.nixlore.dev>
In-Reply-To: <451628.rc2426314335@nixpkgs.nixlore.dev>
References: <451628@nixpkgs.nixlore.dev> <451628.rc2426314335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451628#discussion_r2428043711
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/speakeasy-cli/package.nix b/pkgs/by-name/sp/speakeasy-cli/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +        lib.makeBinPath [
> +          curl
> +          jq
> +          common-updater-scripts
> +        ]
> +      }"
> +
> +      NEW_VERSION=$(curl --silent https://api.github.com/repos/speakeasy-api/speakeasy/releases/latest | jq '.tag_name' | ltrimstr("v") --raw-output)

No? This is a source available repo on github please actually clicking the link for yourself.
