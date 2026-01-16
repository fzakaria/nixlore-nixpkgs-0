From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams/mercury: handle team with external membership
Date: Fri, 16 Jan 2026 19:03:04 +0000
Message-ID: <478845.rc2699645871@nixpkgs.nixlore.dev>
In-Reply-To: <478845.patch.97fe4a07cba3@nixpkgs.nixlore.dev>
References: <478845@nixpkgs.nixlore.dev> <478845.patch.97fe4a07cba3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478845#discussion_r2699645871
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/honeycomb-refinery/package.nix b/pkgs/by-name/ho/honeycomb-refinery/package.nix
> @@ -52,6 +52,5 @@ buildGoModule (finalAttrs: {
>      description = "Tail-sampling proxy for OpenTelemetry";
>      mainProgram = "refinery";
>      license = lib.licenses.asl20;
> -    teams = [ lib.teams.mercury ];

this should be jkachmar and me
