From: "seqizz" <seqizz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polysh: init at 1.0.4
Date: Tue, 10 Mar 2026 09:20:17 +0000
Message-ID: <486570.rc2910401990@nixpkgs.nixlore.dev>
In-Reply-To: <486570.rc2908334316@nixpkgs.nixlore.dev>
References: <486570@nixpkgs.nixlore.dev> <486570.rc2908334316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486570#discussion_r2910401990
X-GitHub-Login: seqizz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polysh/package.nix b/pkgs/by-name/po/polysh/package.nix
> @@ -0,0 +1,30 @@
> +{
> +  lib,
> +  python311Packages,
> +  fetchFromGitHub,
> +}:
> +python311Packages.buildPythonApplication {

Alright looks like I need to switch to asyncio first, thanks for the reminder
