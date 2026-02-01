From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dcv: init at v0.3.1
Date: Sun, 01 Feb 2026 22:21:25 +0000
Message-ID: <483145.rc2752044299@nixpkgs.nixlore.dev>
In-Reply-To: <483145.rc2751856440@nixpkgs.nixlore.dev>
References: <483145@nixpkgs.nixlore.dev> <483145.rc2751856440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483145#discussion_r2752044299
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dc/dcv/package.nix b/pkgs/by-name/dc/dcv/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +
> +buildGoModule (finalAttrs: {
> +  pname = "dcv";
> +  version = "v0.3.1";

no problem, it's my bad. We cannot expect from you to know all the hidden rule of nixpkgs :sweat_smile: Even as a committer, it can be hard sometimes to track them all
