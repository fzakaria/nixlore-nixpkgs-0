From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: add extraNixpkgsConfig argument
Date: Fri, 31 Oct 2025 12:19:10 +0000
Message-ID: <457204.rc2481227606@nixpkgs.nixlore.dev>
In-Reply-To: <457204.rc2481122515@nixpkgs.nixlore.dev>
References: <457204@nixpkgs.nixlore.dev> <457204.rc2481122515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457204#discussion_r2481227606
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/default.nix b/ci/eval/default.nix
> @@ -66,6 +67,9 @@ let
>              "$src/ci/eval/attrpaths.nix" \
>              -A paths \
>              -I "$src" \
> +            --arg extraNixpkgsConfig "${
> +              lib.generators.toPretty { multiline = false; } extraNixpkgsConfig
> +            }" \

Roughly :+1: See my followup comments.
