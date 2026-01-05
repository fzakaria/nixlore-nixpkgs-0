From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] voicevox{,-engine}: 0.25.0 -> 0.25.1; voicevox-core: update modelVersion 0.16.1 -> 0.16.3
Date: Mon, 05 Jan 2026 18:42:38 +0000
Message-ID: <477191.rc2662465008@nixpkgs.nixlore.dev>
In-Reply-To: <477191.rc2662417974@nixpkgs.nixlore.dev>
References: <477191@nixpkgs.nixlore.dev> <477191.rc2662417974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477191#discussion_r2662465008
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/voicevox-core/package.nix b/pkgs/by-name/vo/voicevox-core/package.nix
> @@ -22,7 +22,7 @@ in
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "voicevox-core";
>    version = "0.16.2";

I'm using the exact voicevox-engine used by the upstream voicevox app, and using the model and core version used by that version of voicevox-engine.
