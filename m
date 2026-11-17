From: "duckysocks22" <duckysocks22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] greenlight-stream: init at 2.4.2
Date: Tue, 17 Nov 2026 20:50:17 +0000
Message-ID: <521460.rc4605618180@nixpkgs.nixlore.dev>
In-Reply-To: <521460.rc4565354034@nixpkgs.nixlore.dev>
References: <521460@nixpkgs.nixlore.dev> <521460.rc4565354034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521460#discussion_r4605618180
X-GitHub-Login: duckysocks22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/greenlight-stream/package.nix b/pkgs/by-name/gr/greenlight-stream/package.nix
> @@ -0,0 +1,154 @@
> [...]
> +  cairo,
> +  cups,
> +  gtk3,
> +  pango,
> +  libjpeg_original,
> +  libxkbcommon,
> +  unzip,
> +  electron_42,

The release v2.4.2 of greenlight uses Electron 42, however the master branch is using Electron 43 so I switched the package to instead be pinned to the current most recent commit of greenlight and updated to Electron 43
