From: "lveneris" <lveneris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] helium: init at 0.20.3
Date: Fri, 24 Apr 2026 13:55:48 +0000
Message-ID: <498572.rc3138157519@nixpkgs.nixlore.dev>
In-Reply-To: <498572.rc3137773056@nixpkgs.nixlore.dev>
References: <498572@nixpkgs.nixlore.dev> <498572.rc3137773056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498572#discussion_r3138157519
X-GitHub-Login: lveneris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
> @@ -153,16 +155,18 @@ stdenv.mkDerivation {
>          gtk4
>          libkrb5
>        ];
> -
> +      browserName = chromium.browser.meta.mainProgram;

This approach is more adaptable if more variants are introduced, but I see your point. I will update this to use the same logic as in `chromium/browser.nix`.
