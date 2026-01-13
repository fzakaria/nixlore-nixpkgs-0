From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emoji-runner: init at 3.0.5
Date: Tue, 13 Jan 2026 21:14:01 +0000
Message-ID: <479812.rc2688144297@nixpkgs.nixlore.dev>
In-Reply-To: <479812.patch.f6aa2a624175@nixpkgs.nixlore.dev>
References: <479812@nixpkgs.nixlore.dev> <479812.patch.f6aa2a624175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479812#discussion_r2688144297
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/emoji-runner/package.nix b/pkgs/by-name/em/emoji-runner/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    "-DBUILD_WITH_QT6=ON"
> +    "-DQT_MAJOR_VERSION=6"
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Search for emojis in Krunner and copy/paste them";

You could add the `meta.changelog` that points to the github releases here (https://github.com/alex1701c/EmojiRunner/releases/tag/3.0.5)
