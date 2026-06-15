From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clashtui: 0.2.3 -> 0.3.1
Date: Mon, 15 Jun 2026 11:11:13 +0000
Message-ID: <520788.rc3412987013@nixpkgs.nixlore.dev>
In-Reply-To: <520788@nixpkgs.nixlore.dev>
References: <520788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520788#discussion_r3412987013
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clashtui/package.nix b/pkgs/by-name/cl/clashtui/package.nix
> @@ -2,42 +2,26 @@
> [...]
> -    "--skip=utils::config::test::test_save_and_load"
> -  ];
> -
> -  doInstallCheck = true;
> -
> -  nativeInstallCheckInputs = [
> -    versionCheckHook
> -  ];

Why do you disable the version check?
