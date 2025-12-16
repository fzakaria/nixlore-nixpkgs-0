From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upterm: 0.20.0 hash mismatches
Date: Tue, 16 Dec 2025 14:19:24 +0000
Message-ID: <471298.rc2623476322@nixpkgs.nixlore.dev>
In-Reply-To: <471298.rc2622462285@nixpkgs.nixlore.dev>
References: <471298@nixpkgs.nixlore.dev> <471298.rc2622462285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471298#discussion_r2623476322
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upterm/package.nix b/pkgs/by-name/up/upterm/package.nix
> @@ -16,10 +16,10 @@ buildGoModule (finalAttrs: {
>      owner = "owenthereal";
>      repo = "upterm";
>      rev = "v${finalAttrs.version}";

@hax404
