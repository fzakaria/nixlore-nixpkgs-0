From: "llehouerou" <llehouerou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waves: init at 0.1.39
Date: Wed, 11 Feb 2026 17:06:41 +0000
Message-ID: <489381.rc2794459528@nixpkgs.nixlore.dev>
In-Reply-To: <489381.rc2793771183@nixpkgs.nixlore.dev>
References: <489381@nixpkgs.nixlore.dev> <489381.rc2793771183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489381#discussion_r2794459528
X-GitHub-Login: llehouerou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waves/package.nix b/pkgs/by-name/wa/waves/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Keyboard-driven terminal music player with Soulseek integration, Last.fm scrobbling, and radio mode";
> +    homepage = "https://github.com/llehouerou/waves";
> +    changelog = "https://github.com/llehouerou/waves/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.gpl3Only;

Done, changed to `gpl3Plus`. Thanks for catching that.
