From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weathr: init at 1.4.0
Date: Tue, 17 Feb 2026 12:25:39 +0000
Message-ID: <489687.rc2816785002@nixpkgs.nixlore.dev>
In-Reply-To: <489687.patch.038c6af60d18@nixpkgs.nixlore.dev>
References: <489687@nixpkgs.nixlore.dev> <489687.patch.038c6af60d18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489687#discussion_r2816785002
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/weathr/package.nix b/pkgs/by-name/we/weathr/package.nix
> @@ -1,28 +1,27 @@
> [...]
>    doCheck = false;
>    meta = {
>      description = "Terminal weather app with ascii animation";
>      homepage = "https://github.com/veirt/weathr";
> -    license = with lib.licenses; [ gpl3Plus ];
> -    maintainers = [ /* consider adding youself */ ];
> +    license = with lib.licenses; [gpl3Plus];
> +    maintainers = with lib.maintainers; [sudo-mac phanirithvij];

You didn't add yourself to the maintainers file yet. Please read what I linked previously
