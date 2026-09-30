From: "pta2002" <pta2002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upbrr: init at 0.4.0
Date: Wed, 30 Sep 2026 09:16:46 +0000
Message-ID: <557438.rc4142938435@nixpkgs.nixlore.dev>
In-Reply-To: <557438.rc4139087941@nixpkgs.nixlore.dev>
References: <557438@nixpkgs.nixlore.dev> <557438.rc4139087941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557438#discussion_r4142938435
X-GitHub-Login: pta2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upbrr/package.nix b/pkgs/by-name/up/upbrr/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +  pnpmBuildHook,
> +  typescript,
> +  ffmpeg-headless,
> +  makeWrapper,
> +  gitMinimal,
> +  writableTmpDirAsHomeHook,
> +}:
> +buildGo127Module (finalAttrs: {

Nevermind, pinning it based on this guideline from the reference manual: "Try to use the same node version used upstream"
