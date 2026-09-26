From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: disable daemon_auto_start
Date: Sat, 26 Sep 2026 04:17:50 +0000
Message-ID: <567051.rc4110148931@nixpkgs.nixlore.dev>
In-Reply-To: <567051.patch.dfd9ad2abfb2@nixpkgs.nixlore.dev>
References: <567051@nixpkgs.nixlore.dev> <567051.patch.dfd9ad2abfb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567051#discussion_r4110148931
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
> @@ -59,6 +59,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      "codex-code-mode-host"
>    ];
>  
> +  patches = [ ./no-daemon_auto_start.patch ];

can we add a comment with link to upstream issue
