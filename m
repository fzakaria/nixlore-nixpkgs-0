From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocq-mcp: init at 0.3.1-unstable-2026-07-21; python3Packages.pytanque: init at 0.2.2
Date: Tue, 21 Jul 2026 18:17:34 +0000
Message-ID: <542647.rc3624633569@nixpkgs.nixlore.dev>
In-Reply-To: <542647.rc3608560523@nixpkgs.nixlore.dev>
References: <542647@nixpkgs.nixlore.dev> <542647.rc3608560523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542647#discussion_r3624633569
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rocq-mcp/package.nix b/pkgs/by-name/ro/rocq-mcp/package.nix
> @@ -0,0 +1,54 @@
> +{
> +  lib,
> +  python3Packages,
> +  fetchFromGitHub,
> +  coqPackages,
> +}:
> +

You'll want to update the rev @remix7531
