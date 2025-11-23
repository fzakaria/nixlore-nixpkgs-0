From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 1.0.78 -> 1.0.104
Date: Sun, 23 Nov 2025 15:00:32 +0000
Message-ID: <460710.rc2554134833@nixpkgs.nixlore.dev>
In-Reply-To: <460710.patch.27d49dfeb41c@nixpkgs.nixlore.dev>
References: <460710@nixpkgs.nixlore.dev> <460710.patch.27d49dfeb41c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460710#discussion_r2554134833
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -112,10 +111,30 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>    env.OPENCODE_VERSION = finalAttrs.version;
>    env.OPENCODE_CHANNEL = "stable";
>  
> +  preBuild = ''

Some "why" comments would be nice for future maintainers in this `preBuild` too, for context on the quirks you're working around
