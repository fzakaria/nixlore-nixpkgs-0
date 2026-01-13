From: "Kladki" <Kladki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emoji-runner: init at 3.0.5
Date: Tue, 13 Jan 2026 21:31:50 +0000
Message-ID: <479812.rc2688189909@nixpkgs.nixlore.dev>
In-Reply-To: <479812.rc2688114805@nixpkgs.nixlore.dev>
References: <479812@nixpkgs.nixlore.dev> <479812.rc2688114805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479812#discussion_r2688189909
X-GitHub-Login: Kladki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/emoji-runner/package.nix b/pkgs/by-name/em/emoji-runner/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Search for emojis in Krunner and copy/paste them";
> +    homepage = "https://github.com/alex1701c/EmojiRunner";
> +    sourceProvenance = with lib.sourceTypes; [ fromSource ];

Same as above.
