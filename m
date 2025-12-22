From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voicevox: switch fetchPnpmDeps v2 to fix hash mismatch on darwin
Date: Mon, 22 Dec 2025 09:58:06 +0000
Message-ID: <473123.rc2639323742@nixpkgs.nixlore.dev>
In-Reply-To: <473123.rc2638210124@nixpkgs.nixlore.dev>
References: <473123@nixpkgs.nixlore.dev> <473123.rc2638210124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473123#discussion_r2639323742
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/voicevox/package.nix b/pkgs/by-name/vo/voicevox/package.nix
> @@ -62,7 +62,13 @@ stdenv.mkDerivation (finalAttrs: {
>      ];
>  
>      fetcherVersion = 1;

Thanks! Done.
