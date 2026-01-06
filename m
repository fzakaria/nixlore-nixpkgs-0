From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains: split IDEs into separate nix files & reimplement update scripts
Date: Tue, 06 Jan 2026 20:46:26 +0000
Message-ID: <475183.rc2666242895@nixpkgs.nixlore.dev>
In-Reply-To: <475183.patch.bd6f98bad956@nixpkgs.nixlore.dev>
References: <475183@nixpkgs.nixlore.dev> <475183.patch.bd6f98bad956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475183#discussion_r2666242895
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/ides/writerside.nix b/pkgs/applications/editors/jetbrains/ides/writerside.nix
> @@ -0,0 +1,66 @@
> [...]
> +    };
> +    x86_64-darwin = {
> +      url = "https://download.jetbrains.com/writerside/writerside-243.22562.371.dmg";
> +      sha256 = "0c78b8035497c855aea5666256716778abd46dadf68f51e4f91c0db01f62b280";
> +    };
> +    aarch64-darwin = {
> +      url = "https://download.jetbrains.com/writerside/writerside-243.22562.371-aarch64.dmg";
> +      sha256 = "9d86ef50b4c6d2a07d236219e9b05c0557241fb017d52ac395719bdb425130f5";

Same
