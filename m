From: "imcvampire" <imcvampire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-switch: use cargo-tauri.hook for Darwin .app bundle
Date: Tue, 14 Jul 2026 07:53:26 +0000
Message-ID: <541721.rc3577024253@nixpkgs.nixlore.dev>
In-Reply-To: <541721.patch.444b773f1c42@nixpkgs.nixlore.dev>
References: <541721@nixpkgs.nixlore.dev> <541721.patch.444b773f1c42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541721#discussion_r3577024253
X-GitHub-Login: imcvampire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/cc-switch/package.nix b/pkgs/by-name/cc/cc-switch/package.nix
> @@ -133,6 +126,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      license = lib.licenses.mit;
>      mainProgram = "cc-switch";
>      maintainers = with lib.maintainers; [ imcvampire ];
> -    platforms = lib.platforms.unix;

I think we should keep this one and other logic as this pkg also support non-linux unix platform
