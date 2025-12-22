From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voicevox: switch fetchPnpmDeps v2 to fix hash mismatch on darwin
Date: Mon, 22 Dec 2025 00:00:52 +0000
Message-ID: <473123.rc2638210124@nixpkgs.nixlore.dev>
In-Reply-To: <473123.patch.dfd1a00105f4@nixpkgs.nixlore.dev>
References: <473123@nixpkgs.nixlore.dev> <473123.patch.dfd1a00105f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473123#discussion_r2638210124
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/voicevox/package.nix b/pkgs/by-name/vo/voicevox/package.nix
> @@ -62,7 +62,13 @@ stdenv.mkDerivation (finalAttrs: {
>      ];
>  
>      fetcherVersion = 1;

Please try fetcherVersion 2 which should solve this in most cases.
