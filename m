From: "motiejus" <motiejus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] claude-code: 2.1.49 -> 2.1.52
Date: Wed, 25 Feb 2026 19:52:52 +0000
Message-ID: <493686.rc2855097913@nixpkgs.nixlore.dev>
In-Reply-To: <493686.patch.5d7338861890@nixpkgs.nixlore.dev>
References: <493686@nixpkgs.nixlore.dev> <493686.patch.5d7338861890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493686#discussion_r2855097913
X-GitHub-Login: motiejus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-code/package.nix b/pkgs/by-name/cl/claude-code/package.nix
> @@ -15,14 +15,14 @@
>  }:
>  buildNpmPackage (finalAttrs: {
>    pname = "claude-code";
> -  version = "2.1.50";

The title probably needs an update, since you are also bumping from 2.1.50, not only 49.
